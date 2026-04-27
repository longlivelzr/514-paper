% MATH/CS 514 final project: Lotka-Volterra model with fixed-step RK4.
% The fine-step RK4 solution below is a numerical reference, not an exact solution.

clear; close all; clc;

scriptDir = fileparts(mfilename('fullpath'));
projectRoot = fileparts(scriptDir);

mu = 1;
t0 = 0;
tmax = 20;
hvalues = [0.2, 0.1, 0.05, 0.025];
href = min(hvalues)/16;
z0 = [1.5; 0.5];

figdir = fullfile(projectRoot, 'figures');
tbldir = fullfile(projectRoot, 'tables');
logdir = fullfile(projectRoot, 'logs');
if ~exist(figdir, 'dir')
    mkdir(figdir);
end
if ~exist(tbldir, 'dir')
    mkdir(tbldir);
end
if ~exist(logdir, 'dir')
    mkdir(logdir);
end

F = @(t,z,mu) [z(1)*(1-z(2));
               mu*z(2)*(z(1)-1)];

baseline_h = min(hvalues);
[t_base, z_base] = rk4_solve(F, t0, tmax, z0, baseline_h, mu);
[t_ref, z_ref] = rk4_solve(F, t0, tmax, z0, href, mu);

[errors, observed_order] = compute_errors(F, t0, tmax, z0, hvalues, href, mu);
table_data = table(hvalues(:), errors(:), observed_order(:), ...
    'VariableNames', {'h', 'max_error', 'observed_order'});

disp('Convergence table using fine-step RK4 reference');
disp(table_data);

writetable(table_data, fullfile(tbldir, 'convergence_table.csv'));
write_latex_table(fullfile(tbldir, 'convergence_table.tex'), table_data);

figure('Color', 'w');
plot(t_base, z_base(1,:), 'LineWidth', 1.5);
hold on;
plot(t_base, z_base(2,:), 'LineWidth', 1.5);
grid on;
xlabel('t');
ylabel('population density');
legend('prey x(t)', 'predator y(t)', 'Location', 'best');
title('Lotka-Volterra time series, RK4');
hide_axes_toolbars(gcf);
exportgraphics(gcf, fullfile(figdir, 'time_series.png'), 'Resolution', 300);

figure('Color', 'w');
plot(z_base(1,:), z_base(2,:), 'LineWidth', 1.5);
hold on;
plot(z0(1), z0(2), 'ko', 'MarkerFaceColor', 'k', 'DisplayName', 'initial condition');
plot(1, 1, 'rp', 'MarkerFaceColor', 'r', 'MarkerSize', 11, 'DisplayName', 'equilibrium (1,1)');
grid on;
xlabel('prey x');
ylabel('predator y');
title('Lotka-Volterra phase plane, RK4');
legend('trajectory', 'initial condition', 'equilibrium (1,1)', 'Location', 'best');
axis equal;
hide_axes_toolbars(gcf);
exportgraphics(gcf, fullfile(figdir, 'phase_plane.png'), 'Resolution', 300);

figure('Color', 'w');
loglog(hvalues, errors, 'o-', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
hold on;
valid = errors > 0;
if any(valid)
    anchor_idx = find(valid, 1, 'last');
    h_anchor = hvalues(anchor_idx);
    e_anchor = errors(anchor_idx);
    reference_line = e_anchor*(hvalues/h_anchor).^4;
    loglog(hvalues, reference_line, '--', 'LineWidth', 1.2);
end
grid on;
xlabel('step size h');
ylabel('max error');
legend('RK4 error', 'fourth-order reference slope', 'Location', 'best');
title('RK4 convergence with fine-step reference');
hide_axes_toolbars(gcf);
exportgraphics(gcf, fullfile(figdir, 'convergence_plot.png'), 'Resolution', 300);

initial_conditions = [1.5 0.5 2.0;
                      0.5 1.5 0.75];
figure('Color', 'w');
hold on;
for j = 1:size(initial_conditions, 2)
    z0_j = initial_conditions(:, j);
    [~, z_j] = rk4_solve(F, t0, tmax, z0_j, baseline_h, mu);
    plot(z_j(1,:), z_j(2,:), 'LineWidth', 1.4, ...
        'DisplayName', sprintf('z_0 = [%.2g; %.2g]', z0_j(1), z0_j(2)));
    plot(z0_j(1), z0_j(2), 'o', 'MarkerSize', 5, 'HandleVisibility', 'off');
end
plot(1, 1, 'kp', 'MarkerFaceColor', 'k', 'MarkerSize', 11, ...
    'DisplayName', 'equilibrium (1,1)');
grid on;
xlabel('prey x');
ylabel('predator y');
title('Phase-plane comparison for different initial conditions');
legend('Location', 'best');
axis equal;
hide_axes_toolbars(gcf);
exportgraphics(gcf, fullfile(figdir, 'parameter_or_initial_condition_comparison.png'), 'Resolution', 300);

fprintf('\nGenerated files:\n');
fprintf('  %s\n', fullfile(figdir, 'time_series.png'));
fprintf('  %s\n', fullfile(figdir, 'phase_plane.png'));
fprintf('  %s\n', fullfile(figdir, 'convergence_plot.png'));
fprintf('  %s\n', fullfile(figdir, 'parameter_or_initial_condition_comparison.png'));
fprintf('  %s\n', fullfile(tbldir, 'convergence_table.csv'));
fprintf('  %s\n', fullfile(tbldir, 'convergence_table.tex'));

function dz = lv_rhs(t, z, mu)
    %#ok<INUSD>
    dz = [z(1)*(1-z(2));
          mu*z(2)*(z(1)-1)];
end

function [t, z] = rk4_solve(F, t0, tmax, z0, h, mu)
    nsteps = round((tmax - t0)/h);
    if abs(t0 + nsteps*h - tmax) > 100*eps(max(1, abs(tmax)))
        error('Step size h must divide the interval [t0,tmax].');
    end

    t = t0 + (0:nsteps)*h;
    z = zeros(length(z0), nsteps + 1);
    z(:,1) = z0;

    for n = 1:nsteps
        tn = t(n);
        zn = z(:,n);

        k1 = F(tn, zn, mu);
        k2 = F(tn + h/2, zn + h*k1/2, mu);
        k3 = F(tn + h/2, zn + h*k2/2, mu);
        k4 = F(tn + h,   zn + h*k3,   mu);

        z(:,n+1) = zn + h*(k1 + 2*k2 + 2*k3 + k4)/6;
    end
end

function [errors, observed_order] = compute_errors(F, t0, tmax, z0, hvalues, href, mu)
    [~, z_ref] = rk4_solve(F, t0, tmax, z0, href, mu);
    errors = zeros(size(hvalues));

    for j = 1:length(hvalues)
        h = hvalues(j);
        [~, z_h] = rk4_solve(F, t0, tmax, z0, h, mu);
        stride = round(h/href);
        if abs(stride*href - h) > 100*eps(max(1, abs(h)))
            error('Reference step does not align with h = %.16g.', h);
        end
        ref_indices = 1:stride:size(z_ref, 2);
        if length(ref_indices) ~= size(z_h, 2)
            error('Reference and coarse grids do not have matching time points.');
        end
        diff = z_h - z_ref(:, ref_indices);
        errors(j) = max(sqrt(sum(diff.^2, 1)));
    end

    observed_order = nan(size(hvalues));
    for j = 2:length(hvalues)
        observed_order(j) = log(errors(j-1)/errors(j))/log(2);
    end
end

function write_latex_table(filename, table_data)
    fid = fopen(filename, 'w');
    if fid < 0
        error('Could not open %s for writing.', filename);
    end
    cleanup = onCleanup(@() fclose(fid));

    fprintf(fid, '%% Auto-generated by src/lotka_volterra_rk4.m\n');
    fprintf(fid, '\\begin{tabular}{rcc}\n');
    fprintf(fid, '\\hline\n');
    fprintf(fid, '$h$ & Max error & Observed order \\\\\n');
    fprintf(fid, '\\hline\n');
    for j = 1:height(table_data)
        if isnan(table_data.observed_order(j))
            order_text = '--';
        else
            order_text = sprintf('%.4f', table_data.observed_order(j));
        end
        fprintf(fid, '%.6g & %.6e & %s \\\\\n', ...
            table_data.h(j), table_data.max_error(j), order_text);
    end
    fprintf(fid, '\\hline\n');
    fprintf(fid, '\\end{tabular}\n');
end

function hide_axes_toolbars(fig)
    ax = findall(fig, 'Type', 'axes');
    for k = 1:numel(ax)
        try
            if isprop(ax(k), 'Toolbar') && ~isempty(ax(k).Toolbar)
                ax(k).Toolbar.Visible = 'off';
            end
        catch
        end
        try
            disableDefaultInteractivity(ax(k));
        catch
        end
    end
    drawnow;
end
