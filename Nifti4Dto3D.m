% List of open inputs
% 4D to 3D File Conversion: 4D Volume - cfg_files
parentFolder ='1451_original_PET_1/ADNI';
subFolders = dir(parentFolder);
subFolders = subFolders([subFolders.isdir]); % 仅保留文件夹
subFolders = subFolders(~ismember({subFolders.name}, {'.', '..'})); % 排除 . 和 ..
subFolderNames = {subFolders.name}; % 子文件夹名称列表

disp(class(subFolderNames));
%%
nrun = X; % enter the number of runs here
jobfile = {'E:\PET_brainnet\tauimage\4Dto3D_job.m'};
jobs = repmat(jobfile, 1, nrun);
inputs = cell(1, nrun);
for crun = 1:nrun
    inputs{1, crun} = MATLAB_CODE_TO_FILL_INPUT; % 4D to 3D File Conversion: 4D Volume - cfg_files
end
spm('defaults', 'PET');
spm_jobman('run', jobs, inputs{:});
