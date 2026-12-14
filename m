Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288992;
	b=z3SWuP9A3U3Nrn+CnZ0k7fiXGafoGyLrdyXDpbaUEgdfptoewGP4cgPtKQ7WyCknjh+L
	 Hum8mx5z7WCJXq1cbyFXRo31ZwQU6pMA7sykZvQkE0bCO8tVrzBY1LB5XED8IiuYcP9M4
	 O9JmltKITNlGsI8sTsQiWv2yc875vaXgBZq579VROMOTnYzrfscjiGNZg5vjuJgLlY/HJ
	 g3maaVNbAgrC51/lqhZk1Cu3aQ5s7eu1W1wTtJArKXk6q+GAthO07B8GXZSZ56WD0Z2bQ
	 p1euBZjZP0EzAHPtpKQ/dx2kxilfvO/zcuqWB5hJqog7TiqGRFRbeanCyHrK8wBYDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288992;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ImcQoF61AvBcBSuGBjM2U33hEGFc94sPqwSKwB7TuI0=;
	b=gQOSCpm9kfHJlXPHss9IsYUuNK01mZ8CiIeFvfPYFxiAp/6TdUst95menECKBvPaRlpU
	 n416VjlVnlZrOpnMoD7X+B+UbZqIrxO0wQhJvYUzBf6cHHBLN6bLXsdkaLTkqp6HVfCIb
	 pXFLbQq0XnPHXkuauqFNIWv+COq/2CIvdz5w2XNOWj78ocmDTFRzOg2aFOoo2TTMW47M3
	 6lm6NSNDof7m3zJ+TZ3pkPdVyWMs3szltBGdHtO7HJvw0qFeD/KoYTFCQEhHA2g/jJUM2
	 OH0bhY6Kjktn1je5+fMiRQ7dC/RyhslwOMqJPrIURtm//4VmPCtxgElWUq0zQUVz99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8+L5ufH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3821C606A31F;
	Mon, 14 Dec 2026 22:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8+L5ufH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6390D1F00936;
	Mon, 14 Dec 2026 22:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288992;
	bh=ImcQoF61AvBcBSuGBjM2U33hEGFc94sPqwSKwB7TuI0=;
	h=From:Subject:Date:To:Cc;
	b=M8+L5ufHnrArUmH20KLqlYgACaZ1AfpPpKbgXHsetixRvn3448sDJ1oXgDRMxcWH4
	 pJ2VkVZE8HFeKQEI1Fw7QI2E6SnKBZDN7oidyQO/M2zpp6L1NUMIOaL7S7xn6IZj0m
	 UnueKLIPC09b9Znfbyl8SF3AANMawSm8KjsJVzMXfCjVU0T4oXmxHr4I6uqkq2/NWj
	 dlqER4c5bWYbaP3NM+4LbGMNCM8d+a1qAS0yYlaTQTzNv0KB+6e8ncnyIqON4BpDMk
	 yYaUczckdf8lOWT8Xw5TmWRdhmqWLx3+nUFpyLPKVpjdiC/Q+zcrzdIGSx29/NvT0k
	 Y/riPOh29UzkQ==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/6] fs: free up FMODE_* bits
Date: Mon, 14 Dec 2026 23:56:04 +0100
Message-Id: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXM3Q7CIAyG4VtZemzJII5Eb8V4AF1x+MMW6tRk2
 b0LMx6+zddnAeEcWeDYLJD5FSWOqYTeNUCDSxfG2JcG0xqrjd7je8w3DI+xZ6Q7uzRPgkyhPXS
 6I2sZyueUOcTPpp7Ov5bZX5melaoL74TRZ5doqKeKqg1Vf1TVCazrF5om6p2iAAAA
X-Change-ID: 20261214-work-fmode-cleanups-ecf09515c66e
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4088; i=brauner@kernel.org;
 h=from:subject:message-id; bh=v0+yfIdrlVqDzjuQAHcUT7v8gZIdBGUoqsHp/OLmcwA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQPqUgoneIGGbo+JaWs8zxkxeQFBl5G/ileQ
 MnJUPEyS/yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0DwAKCRCOsFbVPuyx
 LTdNEACHXwCaxu1+a/IOnLSou43MYX2oHtK7bAdfWfElFy8oERnHxE2Zk8M9ZCDDgK0Glpb4+Io
 W25Xq2lDE/jROWxJNogdRX2/rePs9GQAf9Ng/1sm+DsSd69gA6gSWIVFKaLnGj8o7nMuyiz9eoM
 dhXDIi19JgtTONPgjBaOW/Xj0alGVT2rZS1GaMg2V3i+wmbCJvoYcMLicAQN7SZSDAGf4ws7pf+
 6nBuPHXH93f6YFJesjG6btM2i/h4OGhWWzjlcv/fpEKt2gh8sUkMw+F7adiPkmIMkhCKyyL063h
 qGysthA0mTWcE8LrJa7CPwmP06W0oDrn5HmdKP4DKyobylJnzCktCzGd6WGZwjz6jY5QhSceRJg
 OHGEd2oKMr4zu7cJC/UWUgThUj8Y3dzBWnvuzQJGlejcaiEOIuH7mOxHp16jjf+sVwuLg3rB7FN
 Mat4Vxw3b8aVX5bjpH3nKh4BjOv22dZXIBj/IdJVjZ5pfLZJRBhMz48TQnKCCAYmyACMNQjIQ4q
 Czdke/vHAtlVojtUgE8i/IeHrPCuRq0BMNp+Yt7mlCeHJ6l2G5vZ3gwGV2Vun9LIGRnUy0Wu1cj
 W7/8l1z9qh9N/prZ3OjpkvA1Fhb+9xztrBDmBudeW9H4ZbUuvttP6kXz8LBv4FuK9NAhIPa9Xct
 bikO/5epkv69fVA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Hey,

Another year has passed (almost) and it's time for another round of
"Let's free up FMODE_* bits.". For 2027, the VFS will start requiring
expensive gifts, praise, and sacrifices to Cthulhu for anyone that wants
to use an FMODE_* bit.

We have three bits left 8, 30, and
31. Bits 30 and 31 were freed when FMODE_BUF_RASYNC and FMODE_BUF_WASYNC
moved to fop_flags in 2024 but we never added a comment for them so
they're easy to miss. And FMODE_EXEC is never raised in f_mode at all.
It only ever shows up as __FMODE_EXEC in the open flags.

This series frees up four precious more bits so we go from 3 free bits
to 7

(1) 5
(2) 8
(3) 12
(4) 13
(5) 23
(6) 30
(7) 31

struct file stays the same size. These are the pahole numbers from gcc
16 builds and they're the same before and after this series:

                    struct file   filp object   file_ra_state
    x86_64              176           192             32
    arm64               176           192             32
    i386                120           128             28
    x86_64 RT           216           256             32

* Fix the outdated cacheline comments in struct file and add the
  missing comment for bits 30 and 31.

* Free up FMODE_EXEC. NFS stashes the bit in nfs_open_context->mode so
  it gets its own NFS_FMODE_EXEC with the same value and nothing changes
  for NFS. __FMODE_EXEC becomes a plain kernel internal open flag next
  to __O_REGULAR.

* Move FMODE_HAS_METADATA to fop_flags. Whether ->read_iter() and
  ->write_iter() understand IOCB_HAS_METADATA is a property of
  def_blk_fops. Whether the disk has an integrity profile is now checked
  for each I/O and a disk without one still gets -EINVAL. Without
  O_DIRECT io_uring now returns -EOPNOTSUPP instead of -EINVAL and a
  disk that gets an integrity profile after it has been opened can use
  it without being reopened. I don't think either matters.

* Document where a new flag for an open file should go. None of the
  requests we got this year actually needed a bit in struct file:
  FMODE_RMAP_EXCLUDE is a property of the mapping and mm NAKed it,
  FMODE_CAN_DMABUF_IO is ->init_dma_buf_io_ctx() plus checks for each
  I/O, FMODE_SERVE_FILE is only needed during open, and Linus'
  FMODE_DIR_EOF ended up as FOP_DIR_EOF.

* Move FMODE_RANDOM and FMODE_NOREUSE into struct file_ra_state. Only
  readahead and reclaim look at them.

Thanks!
Christian

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (6):
      fs: update outdated struct file comments
      nfs: don't use FMODE_EXEC
      fs: free up FMODE_EXEC
      block: move FMODE_HAS_METADATA to fop_flags
      docs/vfs: document where flags of an open file go
      mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra

 Documentation/filesystems/vfs.rst  | 51 ++++++++++++++++++++++++++++++++++++++
 block/fops.c                       | 12 ++++++---
 fs/ceph/addr.c                     |  2 +-
 fs/f2fs/file.c                     |  2 +-
 fs/nfs/internal.h                  |  5 +++-
 fs/nfs/nfs4proc.c                  |  6 ++---
 fs/nfs/nfs4trace.h                 |  2 +-
 fs/nfs/nfstrace.h                  |  4 +--
 fs/notify/fanotify/fanotify_user.c |  2 +-
 fs/smb/server/vfs.c                |  4 +--
 include/linux/fcntl.h              | 11 ++++++++
 include/linux/fs.h                 | 32 ++++++++++++++----------
 include/linux/mm_inline.h          |  2 +-
 include/linux/nfs_fs.h             |  2 ++
 include/trace/misc/fs.h            |  3 +--
 include/trace/misc/nfs.h           |  7 ++++++
 include/uapi/asm-generic/fcntl.h   |  4 +--
 io_uring/rw.c                      |  2 +-
 mm/fadvise.c                       |  8 +++---
 mm/readahead.c                     |  3 ++-
 security/apparmor/lsm.c            |  2 +-
 security/tomoyo/tomoyo.c           |  2 +-
 22 files changed, 127 insertions(+), 41 deletions(-)
---
base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
change-id: 20261214-work-fmode-cleanups-ecf09515c66e

