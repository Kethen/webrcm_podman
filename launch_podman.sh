set -xe

IMAGE_TAG="webrcm_podman"

if ! podman image exists $IMAGE_TAG
then
	podman image build -f Dockerfile -t $IMAGE_TAG --no-cache --layers=false
fi

podman run \
	--rm -it \
	--net host \
	--entrypoint /bin/bash \
	-w /webrcm \
	$IMAGE_TAG \
	-c '
	#bash -l
	pnpm run dev
'
