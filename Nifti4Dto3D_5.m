% List of open inputs
% 4D to 3D File Conversion: 4D Volume - cfg_files
%outputDirectory = "3D_5"
% 1. 指定目标文件夹路径
folderPath = 'Dicom2Nifti_5'; % 例如：'C:\MyFolder'

% 2. 设置目标后缀（例如：txt）
fileExtension = '*.nii';

% 3. 获取文件列表结构体
fileList = dir(fullfile(folderPath, fileExtension));
fileName = {fileList.name};
disp(fileName{1});%output:002_S_4229_20171003155447.nii   
disp(class(fileName));%output:cell
disp(size(fileName,2));%output:271
fullPaths = fullfile(folderPath, fileName(1));
disp(fullPaths);%output:{'Dicom2Nifti_5\002_S_4229_20171003155447.nii'}
%%
nrun = size(fileName,2); % enter the number of runs here
jobfile = {'E:\PET_brainnet\script\Nifti4Dto3D_5_job.m'};
disp(nrun);%output:271
%%
jobs = repmat(jobfile, 1, nrun);
inputs = cell(1, nrun);
for crun = 1:nrun
    % 若需要完整路径，可使用以下方式生成
    fullPaths = fullfile(folderPath, fileName(crun));
    inputs{1, crun} = fullPaths; % 4D to 3D File Conversion: 4D Volume - cfg_files
    disp(fullPaths);
end
spm('defaults', 'PET');
spm_jobman('run', jobs, inputs{:});