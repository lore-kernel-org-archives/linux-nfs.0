Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827226;
	b=4MuxOpHY7bT8/lSWPltKMjExwvtP6K/HDfTCBPHtat+G+z6JnNDQOGGmVCRz1LV5dXj0
	 bYmYuVwlLmLNEzLZjvZ/ZemziAolKnlCZr1UtWMT8W8MaAiHuFFiscmeAVViKP3ge9LL3
	 pzGwRVGR+d54tna6i6DQ7hssAVocPkvOeoFMJoEMEma3la/3QnRZRwHGXqdwNpUocfa1T
	 f050Z5XVvhbrmsPfWIOQpN2Ab0Lwv06Bl0/LZ7RPhoOHqSDHfYhotx/hFNDpzRc3DQ4rN
	 laNtqbQzxKiRRydOLF3L+4q5Vk3yWgeHzVOITXCf7pD63YedVoYKlsZ7R0lx/dD+rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aPXUyEEo7VQN7H6tk2NSRqM3MQd/5ucaoMO7o0xQ99E=;
	b=jULe1om/Y27eg5xgDsuErM/Fs3DAW5tfUB6YQOWFKYi8KykNZvPUCzbCPqD6Upb3rQNQ
	 JAuoWuf2yiSrZ7QxecvQ+D7JHwYFUqHd/48wbUOB1owSBemmNA5bef4V/2T4tgeXQaaI8
	 jH9zjOnqTGDmwBKPh9QhskGmsmmMTTQDtrBm2/dZP+4SWbtPzt3KOAz+owk21dcy2TKIJ
	 g4PogbQgvyIf1kHg0u0zNHHgSe8SmuJoU9MgZcfGO+n68Z0R4Ct4rOQLnC7i9OJEv5oGA
	 g1YodWh9YsK62d4FLrHBiwNjV5CV+QDfuKYFeVBz03CZrU16Sce+uWzOOiouqSQEImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8wos6Vp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0547660A380A
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0547660A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8wos6Vp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so572490f8f.1
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827223; x=1797432023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPXUyEEo7VQN7H6tk2NSRqM3MQd/5ucaoMO7o0xQ99E=;
        b=C8wos6VpKOeZWMY0ZpSlgqIrNf6acnc5MoLoNn0D07GJyCH7Gq80BJ1DXkIWKESFvD
         YOlokraIdq2zoQ+ydl2V0Hg3DDVEcKzNMM84njdbGCWpg2xyyFkoTF/HIyM8ZJP8xQFw
         o5qn1o0MJz9Yelvy/SM4k5R4eRGpCNw/hDSHCVNXn4ihHcyJpAiaGSUBr1PVMUq0uOGV
         hDeoA0GsbDG38jijNFoe1250Eg1EDMuruPmmNlpJElLDCQs38Evhakb+s8Leo02p+eI/
         4MKY3V8q3E0jPMsfFaDrCYJjt+L7o2VLHFV74pGpIHOs4Vw4snzjj/VHusf5zYAavNjY
         /Y0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827223; x=1797432023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPXUyEEo7VQN7H6tk2NSRqM3MQd/5ucaoMO7o0xQ99E=;
        b=oxWLOsTWkJdHD9CtRZy2KIxTFFOcJA0ipCKd2wR8etuGYp5E7boLAhlJTgGBijFRjR
         dZ9i0vv33VQPM0DG73T158zCbs/wN8u3LqaPHMe/0DdklFDe4oAoOlKwJMeg/7Bwtej5
         qeIAYdLlQPmd6MTONEFCCkBlvkir50eJkRoSkE+zqhvne3PHkPcBlD6JkVZT/RHupoEW
         h3eQ1ganiprvyZwGNx/WG0ENKWN5lG9Eldqsu44ggcTo314RlN4zcQfn6S8tSj90EHCV
         i6No19+NpHM0dy/MfgydrilJURgFhUxWO1f7XXXmGerz1fkqQCGYpk33HMy3yLFUsCVk
         qu5A==
X-Forwarded-Encrypted: i=1; AL+hErG844XpnG0OJ6rPCmcWI7TOZt9vnzTfexR6+fTrtqN9c70ppM2jNzh8c6DpvNFvQCQrastUq+4tnsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBrzNLJt9peNgptp8D6T2Gbuq5HSliREv41l6DJ8+wLhmsV+vE
	o7R/+LvJ/IfXIVLdI4CR3bYw7gL6srFBbvjJvvDZMWJHH8Z4SEoGA8sp
X-Gm-Gg: AZFdTZfMhyywkF3i4e29uGc6FmZe7L3Eb9uG2HEEfFsreemcDCdoDzYUdcBxEQIpEKs
	xE9X0Onp54q8FUIX0JhwxfI8nXqtDX4Y45T1nJTzvH9M2Y3Q22ZFjJ/cmgyao2EY32HUvkcxh/Z
	kucTroviQwFANt4lcYP4cBtN+Y6sbRL/qAFVrmcYMEAeL1leMLm5oaatGeNI8eWYOsXiLW1hqLa
	TjxH48ym44iyyM1rDYXOqq40CQq4V+QDaGd6c36drp1YvYcsmhJMQyjLNX18B1ggJv5bnLeAg6Z
	ewUiLra8Tam36ktm69EGXTZI1DNNcsFw4A9Ze2dzqID4+AxfQ7A4n5vxWXRCPdVKKhGqt0iH37B
	6sPcp6r0b7ibITRHXS/160IwyBffUhdXcO4rYcc0D455nE0Hf3+PCTSL+gMCRDr+auBJnzHYfjr
	hS5w+UhGTygprLrGwVUx6A3FzW/o1bqB6UEyxj6tcBrI7Cjg7wvSSqTo7yYvjjjbPfTXloFc5et
	nBFzjj8H9FXeV7IdVQJql9/QEeODgYwkL2O8BFUMHLLDBNfGH8PkKzhnk01cXUYTtGiJA4eGZtO
	GBeMhpgRMSY1cmA0hrYR17Tr
X-Received: by 2002:a05:6000:45c1:b0:4e1:92b2:b172 with SMTP id ffacd0b85a97d-4e192b2b1afmr168033f8f.22.1796827223003;
        Wed, 09 Dec 2026 06:40:23 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:22 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 12/12] docs: add fileattr API documentation
Date: Wed,  9 Dec 2026 15:39:51 +0100
Message-ID: <20261209143951.211723-13-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add documentation for the fileattr API.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v8 changes:
- flag table: 
  - improve legend, add RO/M which will be used for the future MAYSHARE
    xflag;
  - make legend normal text instead of a note;
  - add note that any xflag may be writable when using masks, according
    to filesystem capabilities;
  - improve language and clarity of flag descriptions;
  - re-order *INHERIT flags to be right above their normal counterparts,
    mirroring PROJID;
- improve language of [#rw0] note;
- add nested bullet point list for what to do when adding xflag counterparts
  of flags and mention also updating the fill_* helpers;
- change "host namespace" to "initial user namespace" in -EINVAL cases;
- punctuation fixes.

v7 changes:
- correct FILESTREAM description (it's settable also on files);
- correct FS_EXTENT_FL ro/rw status for SETFLAGS;
- improve PROJID note to also include fsx_projid, since that's the name
  of the field for fsxattr;
- add get_only_masks note on file_getattr() description;
- improve wording and add flag table reference in description of how
  filesystems can handle flags (the sentence under the fill_* helper
  signatures);
- improve locking description;
- add detail of how file_[gs]etattr behave on missing ->fileattr_[gs]et();
- add note to specify rw_mask == 0 behaviour in file_setattr() summary;
- update filesystem contract to explain that ->fileattr_set() can
  receive rw_mask == 0 because of RMW no-op, i.e. setting the flags
  exactly as they are already set on the inode. (this is the change
  related to the ecryptfs fix, because ecryptfs' vfs_fileattr_get returns
  masks when running on masks filesystems, but a chattr -d on a file
  without d (no-op) makes vfs set rw_mask == 0 during conversion, which
  gets passed to ecryptfs' fileattr_set and then rejected by the inner
  vfs_fileattr_set).
- (drop RVB because of these changes)


v6 changes:
- rename first table column from "Flag" to "Attribute" and add "Value
  field" column;
- clarify get_only_masks wording (rw and/or ro).

 Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  20 +-
 3 files changed, 509 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst

diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/filesystems/fileattr.rst
new file mode 100644
index 000000000000..d934a8167b8f
--- /dev/null
+++ b/Documentation/filesystems/fileattr.rst
@@ -0,0 +1,496 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+============
+Fileattr API
+============
+
+Overview
+========
+
+The fileattr API provides a modern way to query and modify file attributes and
+it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
+(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)`) and
+``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
+:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
+
+The "file attributes" that this document refers to are an overlap of the ones
+reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. immutable
+or append-only). Not to be confused with "Extended attributes", which are
+the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
+
+.. note::
+    For usage by userspace, see :manpage:`file_getattr(2)`,
+    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
+
+Userspace API Summary
+=====================
+
+struct file_attr is versioned by size:
+
+- ``VER0``: The base structure, equivalent to struct fsxattr.
+- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` fields,
+  see :ref:`Masks <masks>` for more details.
+
+.. kernel-doc:: include/uapi/linux/fs.h
+   :identifiers: file_attr
+
+.. _fileattr_flags:
+
+Flag Reference
+==============
+
+This is the full list of currently implemented ``FS_XFLAG_*`` and ``FS_*_FL``
+flags.
+
+Each ``FLAG`` name in the Attribute column corresponds to a ``FS_XFLAG_FLAG``
+and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
+
+The ``XFlag`` and ``Flag`` columns show how each flag can be handled,
+respectively, through ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()`` and
+``FS_IOC_[GS]ETFLAGS``:
+
+- ``RW``: Read-write.
+- ``RO``: Read-only.
+- ``RW/M``: Read-write, available *only* with :ref:`masks <masks>`.
+- ``RO/M``: Read-only, available *only* with :ref:`masks <masks>`.
+- ``-``: Not supported by that API.
+
+Filesystem support may still vary.
+
+.. note::
+   With ``AT_FILEATTR_MASKS`` and on mask-aware filesystems, any XFlag can be
+   RW, provided the filesystem advertises it in ``fa_xflags_rw_mask``.
+
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| Attribute             | XFlag     | Flag | Value field         | Description and Constraints                      |
++=======================+===========+======+=====================+==================================================+
+| ``IMMUTABLE``         | RW        | RW   | \-                  | Inode cannot be modified. Requires               |
+|                       |           |      |                     | ``CAP_LINUX_IMMUTABLE``.                         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``APPEND``            | RW        | RW   | \-                  | All writes are append only. Requires             |
+|                       |           |      |                     | ``CAP_LINUX_IMMUTABLE``.                         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``SYNC``              | RW        | RW   | \-                  | File writes and directory updates are            |
+|                       |           |      |                     | synchronous.                                     |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NOATIME``           | RW        | RW   | \-                  | Do not update inode access time (atime).         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NODUMP``            | RW        | RW   | \-                  | Exclude file from dump/backup utilities.         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``DAX``               | RW        | RW   | \-                  | Direct Access (DAX) I/O (regular files and       |
+|                       |           |      |                     | directories only); mutually exclusive with       |
+|                       |           |      |                     | ``FS_XFLAG_VERITY``.                             |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``VERITY``            | RO        | RO   | \-                  | fs-verity enabled (set via                       |
+|                       |           |      |                     | ``FS_IOC_ENABLE_VERITY`` ioctl).                 |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``CASEFOLD``          | RO        | RW   | \-                  | Case-insensitive lookups.                        |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``COMPR``             | RO        | RW   | \-                  | Compressed file or directory.                    |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``ENCRYPT``           | RO        | RO   | \-                  | Encrypted file or directory.                     |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``PROJINHERIT``       | RW        | RW   | \-                  | Inherit project ID on newly created files        |
+|                       |           |      |                     | (directories only).                              |
+|                       |           |      |                     | Updates require ``init_user_ns``.                |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``PROJID``            | RW/M [#r]_| \-   | ``fa_projid`` [#r]_ | File has Project ID (``VER1``).                  |
+|                       |           |      |                     | Updates require ``init_user_ns``.                |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``RTINHERIT``         | RW        | \-   | \-                  | Inherit realtime bit on newly created files      |
+|                       |           |      |                     | (directories only; XFS).                         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``REALTIME``          | RW        | \-   | \-                  | Realtime volume storage (regular files only;     |
+|                       |           |      |                     | XFS).                                            |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``PREALLOC``          | RO        | \-   | \-                  | File has preallocated extents (XFS).             |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NOSYMLINKS``        | RW        | \-   | \-                  | Disallow creation of symlinks (directories       |
+|                       |           |      |                     | only; XFS).                                      |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``EXTSZINHERIT``      | RW        | \-   | ``fa_extsize``      | Inherit extent size allocator hint               |
+|                       |           |      |                     | (directories only; XFS).                         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``EXTSIZE``           | RW        | \-   | ``fa_extsize``      | Extent size allocator hint (regular files only;  |
+|                       |           |      |                     | XFS).                                            |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NODEFRAG``          | RW        | \-   | \-                  | Disable filesystem defragmentation for file      |
+|                       |           |      |                     | (XFS).                                           |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``FILESTREAM``        | RW        | \-   | \-                  | Enable filestream allocator (XFS).               |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``COWEXTSIZE``        | RW        | \-   | ``fa_cowextsize``   | Copy-on-Write extent size allocator hint         |
+|                       |           |      |                     | (regular files and directories only; XFS).       |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``CASENONPRESERVING`` | RO        | \-   | \-                  | Case of filenames not preserved.                 |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``HASATTR``           | RO        | \-   | \-                  | Inode has extended attributes (XFS).             |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``SECRM``             | \-        | RW   | \-                  | Secure deletion.                                 |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``UNRM``              | \-        | RW   | \-                  | Undelete.                                        |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``DIRTY``             | \-        | RO   | \-                  | Dirty (reserved for compression).                |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``COMPRBLK``          | \-        | RO   | \-                  | One or more compressed clusters.                 |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NOCOMP``            | \-        | RW   | \-                  | Don't compress.                                  |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``BTREE`` /           | \-        | RO   | \-                  | Btree format / hash-indexed directory.           |
+| ``INDEX``             |           |      |                     |                                                  |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``JOURNAL_DATA``      | \-        | RW   | \-                  | Journaled file data (ext4).                      |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NOTAIL``            | \-        | RW   | \-                  | File tail should not be merged.                  |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``DIRSYNC``           | \-        | RW   | \-                  | Directory updates are synchronous (directories   |
+|                       |           |      |                     | only).                                           |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``TOPDIR``            | \-        | RW   | \-                  | Orlov allocator hint to spread subdirectories    |
+|                       |           |      |                     | across block groups (directories only).          |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``EXTENT``            | \-        | RW   | \-                  | Inode uses extents (ext4).                       |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``NOCOW``             | \-        | RW   | \-                  | Do not CoW file.                                 |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+| ``INLINE_DATA``       | \-        | RO   | \-                  | File data is stored inline in the inode.         |
++-----------------------+-----------+------+---------------------+--------------------------------------------------+
+
+.. [#r] The project ID can also be changed with ``FS_IOC_FSSETXATTR`` (or
+   file_setattr() without masks), by passing a modified ``fsx_projid`` /
+   ``fa_projid`` directly, because only the ``FS_XFLAG_PROJID`` xflag was added
+   in ``VER1``, while the project ID field was available before that.
+
+.. _masks:
+
+Masks
+=====
+
+In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` and
+``fa_xflags_ro_mask`` fields, to enable its usage without needing a
+Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATTR``
+require.
+
+To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at_flags``
+argument of file_getattr() / file_setattr(), otherwise the normal behaviour is kept.
+
+.. note::
+   For filesystems that don't support masks (and for userspace without
+   ``AT_FILEATTR_MASKS``), conversion between the two formats on set is handled
+   by the VFS as described :ref:`below <conversion>`.
+
+On file_getattr()
+-----------------
+
+- If the filesystem supports mask reporting, file_getattr() populates
+  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this inode,
+  and ``fa_xflags_ro_mask`` with all read-only xflags it supports reporting.
+- If the filesystem does not support masks, file_getattr() sets to ``0``
+  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
+
+.. note::
+   Transitional filesystems using ``get_only_masks`` only report masks on
+   get (so ``fa_xflags_rw_mask`` may be ``0`` while ``fa_xflags_ro_mask`` is
+   populated) and behave like filesystems without mask support on set.
+
+.. caution::
+
+   Passing the result of file_getattr() directly into file_setattr()
+   like this (e.g. in backup/sync workloads)::
+
+       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
+       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
+
+   is a change of behaviour compared to the unmasked APIs, where unsupported
+   flags were often silently dropped:
+
+   - on filesystems without mask support, file_getattr() returns
+     ``fa_xflags_rw_mask = 0``, causing file_setattr() to fail with
+     ``-EINVAL``;
+   - on filesystems with mask support, file_getattr() returns all supported
+     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() tries to set
+     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``file2``
+     doesn't support all of them, instead of silently dropping them.
+
+   With masks, the program can inspect ``file2``'s masks first and decide how
+   to handle unsupported flags.
+
+On file_setattr()
+-----------------
+
+- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes to
+  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
+  ``-EINVAL`` [#rw0]_.
+- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmodified.
+- For boolean attributes:
+
+  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags``
+    enables the feature.
+  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the bit in
+    ``fa_xflags`` disables the feature.
+
+- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEXTSIZE``):
+
+  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`` sets
+    the attribute, taking the value from the corresponding field in the struct.
+  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit in
+    ``fa_xflags`` and setting the field value to ``0`` unsets/clears the
+    attribute. If instead the field value is left non-zero, the request fails
+    with ``-EINVAL``.
+
+- Validation:
+
+  - If the filesystem supports masks, requesting modification of any flag not
+    advertised in the filesystem's writable mask fails with ``-EOPNOTSUPP``.
+  - If the filesystem does not support masks, requesting modification of any
+    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
+
+.. [#rw0]
+   This only applies to originally masked requests, both from userspace and
+   from in-kernel callers, and doesn't apply to converted masked requests. In
+   these a ``fsx_xflags_rw_mask`` of ``0`` should be treated as a no-op as
+   detailed in :ref:`Filesystem Contract for Masks <contract>`.
+
+Usage Examples
+--------------
+
+See :manpage:`file_setattr(2)` for examples.
+
+Behaviour without ``AT_FILEATTR_MASKS``
+=======================================
+
+When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr() behave
+in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
+respectively.
+
+In-Kernel Filesystem Interface
+==============================
+
+Filesystem Operations
+---------------------
+
+Filesystems wanting to implement this API need to set the ``fileattr_get`` and
+``fileattr_set`` functions in ``struct inode_operations``:
+
+.. code-block:: c
+
+    struct inode_operations {
+        ...
+        int (*fileattr_get)(struct dentry *dentry, struct file_kattr *fa);
+        int (*fileattr_set)(const struct mnt_idmap *idmap, struct dentry *dentry,
+                            struct file_kattr *fa);
+        ...
+    };
+
+Internal Structure: struct file_kattr
+-------------------------------------
+
+Defined in ``<linux/fileattr.h>``:
+
+.. code-block:: c
+
+    struct file_kattr {
+        u32  flags;              /* FS_*_FL legacy flags */
+        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
+        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / flags to set (set) */
+        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) */
+        u32  fsx_extsize;        /* Extent size hint */
+        u32  fsx_nextents;       /* Extent count */
+        u32  fsx_projid;         /* Project ID */
+        u32  fsx_cowextsize;     /* CoW extent size hint */
+        bool flags_valid:1;      /* Legacy flags valid */
+        bool fsx_valid:1;        /* Modern xflags valid */
+        bool has_masks:1;        /* Struct has valid masks */
+        bool use_masks:1;        /* In-kernel callers need to set this to use masks (set) */
+        bool get_only_masks:1;   /* Transitional: fs supports rw/ro masks on get, but wants an unmasked request on set */
+    };
+
+Fields of struct file_kattr have the same semantics as their user-facing
+counterparts in struct file_attr above.
+In addition, struct file_kattr has:
+
+``flags``
+    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` and ``FS_IOC_SETFLAGS``.
+
+``flags_valid`` / ``fsx_valid``
+    - get: hints from the caller indicating which attributes it intends
+      to read, both may be ``true``.
+    - set: indicates which attributes were filled by the caller (``flags`` vs.
+      ``fsx_xflags``/``fsx_*``).  Syscalls/ioctls only set one, in-kernel
+      callers reusing the result of a ``->fileattr_get()`` may pass both.
+      Masked requests always have ``fsx_valid = true`` and
+      ``flags_valid = false``.
+
+``has_masks``
+    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask`` contain
+    valid masks.
+
+``use_masks``
+    Indicates whether the set request uses mask semantics (the in-kernel
+    equivalent of ``AT_FILEATTR_MASKS``).
+
+``get_only_masks``
+    Transitional flag indicating that the filesystem supports reporting
+    ``fsx_xflags_rw_mask`` and/or ``fsx_xflags_ro_mask`` on get, but still
+    expects unmasked input in ``->fileattr_set()``.  If a filesystem wants to
+    accept masks on set it **must** make sure all of its writable ``FS_*_FL``
+    flags have ``FS_XFLAG_*`` counterparts, otherwise ``FS_IOC_SETFLAGS`` will
+    fail when setting a flag without an xflag counterpart.
+
+.. _contract:
+
+Filesystem Contract for Masks
+-----------------------------
+
+When a filesystem accepts masks on ``->fileattr_set()``:
+
+- ``fsx_xflags_rw_mask`` is validated by the VFS against the ``rw_mask``
+  returned by ``->fileattr_get()``.
+- ``fsx_xflags`` is clamped to only contain bits within ``fsx_xflags_rw_mask``.
+- For ``AT_FILEATTR_MASKS`` calls:
+
+  - ``fsx_*`` value fields are ``0`` unless enabled in ``fsx_xflags``.
+
+- For unmasked calls converted by fileattr_set_to_masks():
+
+  - Unchanged ``fsx_*`` fields won't be in ``fsx_xflags_rw_mask`` and are
+    preserved (or ``0`` for ``FS_IOC_SETFLAGS``).
+  - If the caller wanted to do a no-op, i.e. it passed the same flags that were
+    already present on the inode, ``fsx_xflags_rw_mask`` will be ``0`` when it
+    arrives at ``->fileattr_set()``, so filesystems should treat this case as a
+    no-op instead of rejecting it.
+
+- After validation and (if necessary) conversion, the VFS passes the resulting
+  struct file_kattr to ``->fileattr_set()`` with ``has_masks = true``,
+  ``fsx_valid = true``, and ``flags_valid = false``.
+- The filesystem should validate the request with fileattr_fsx_masks_ok()
+  and must modify **only** the attributes selected in ``fsx_xflags_rw_mask``.
+
+VFS Helpers
+-----------
+
+When implementing ``->fileattr_get()``, filesystems can populate struct
+file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags()::
+
+    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
+
+    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
+
+This way filesystems can handle flags internally either as ``FS_*_FL`` flags or
+``FS_XFLAG_*`` xflags and let the VFS translate the flags with counterparts,
+as listed in the :ref:`Flag Reference <fileattr_flags>`.
+
+New and mask-aware drivers should use fileattr_fill_xflags() and set
+``fa->has_masks = true`` along with their supported masks, while
+``FS_*_FL``-only drivers use fileattr_fill_flags().
+
+Drivers that only support ``FS_*_FL`` flags can check for unsupported
+xflags in ``->fileattr_set()`` using fileattr_has_fsx(). Drivers using
+``FS_XFLAG_*`` can validate supported xflags and values with
+fileattr_fsx_ok() or against allowed masks with fileattr_fsx_masks_ok()::
+
+    bool fileattr_has_fsx(const struct file_kattr *fa);
+
+    bool fileattr_fsx_ok(const struct file_kattr *fa, const u32 supported);
+
+    bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+                               const u32 allowed_rw,
+                               const u32 allowed_ro);
+
+See :ref:`Flag Reference <fileattr_flags>` for the ``FS_*_FL`` to
+``FS_XFLAG_*`` translation mapping.
+
+.. _conversion:
+
+VFS Conversion Helpers
+----------------------
+
+With fileattr_set_convert(), the VFS bridges differing caller and driver
+capabilities automatically using the inode's current attributes retrieved via
+vfs_fileattr_get():
+
+- fileattr_set_to_masks(): Converts non-masked requests (``FS_IOC_SETFLAGS``,
+  ``FS_IOC_FSSETXATTR``, file_setattr() without ``AT_FILEATTR_MASKS``, or
+  in-kernel callers with ``use_masks = false``) to a masked request when
+  targeting a filesystem that accepts masks on set.
+- fileattr_set_from_masks(): Converts masked requests (file_setattr() with
+  ``AT_FILEATTR_MASKS``) to unmasked format when targeting a
+  filesystem that doesn't accept masks on set.
+- flags_to_xflags() / xflags_to_flags(): Convert between ``FS_XFLAG_*`` xflags
+  and ``FS_*_FL`` flags.
+
+Adding New Flags
+----------------
+
+When adding new xflags or value attributes:
+
+- New flags should target the ``VER1+`` syscall API (``FSX_FILEATTR_MASK``)
+  only, keeping ``FSX_FSXATTR_MASK`` and ``FSX_RDONLY_MASK`` frozen except
+  when exposing xflag counterparts for existing ``FS_*_FL`` flags.
+- When adding a ``FS_XFLAG_*`` counterpart to a ``FS_*_FL`` flag:
+
+  - add it to ``FSX_COMMON`` / ``FS_COMMON_FL`` *only* if it has the same
+    read-only / read-write behaviour across both ``FS_IOC_SETFLAGS`` and the
+    xflags APIs [#excomm]_,
+  - add the counterpart to the :ref:`table above <fileattr_flags>` and move the
+    line up so it's grouped with the other flags with counterparts,
+  - add the conversion code in fileattr_fill_flags() and
+    fileattr_fill_xflags().
+
+- Filesystems that only want to report new read-only flags on get without
+  converting ``->fileattr_set()`` to masks have to change their
+  ``->fileattr_get()`` so that it:
+
+  - sets ``has_masks = true``,
+  - sets ``get_only_masks = true``,
+  - sets the xflag bit(s) they want to report as read-only in
+    ``fsx_xflags_ro_mask``.
+
+.. [#excomm] For example ``FS_XFLAG_CASEFOLD`` and ``FS_XFLAG_COMPR``, which
+   are writable via ``FS_IOC_SETFLAGS`` but read-only in xflags, must not be
+   added to ``FSX_COMMON``.
+
+Mask-Aware Driver Example
+-------------------------
+
+An example of a filesystem that supports masks can be found in ``fs/ntfs/file.c``.
+
+Locking
+-------
+
+- Callers of vfs_fileattr_set() must hold mount write protection via
+  mnt_want_write() / mnt_want_write_file() and must not hold inode_lock().
+- ``->fileattr_set()`` is always called with exclusive inode_lock() held.
+- ``->fileattr_get()`` is called unlocked from vfs_fileattr_get() and with
+  exclusive inode_lock() held from vfs_fileattr_set(), so implementations must
+  neither acquire inode_lock() nor assume it is held.
+
+Permissions
+-----------
+
+- Inode ownership or ``CAP_FOWNER`` in the owning user namespace is required.
+- Modifying ``FS_XFLAG_IMMUTABLE`` or ``FS_XFLAG_APPEND`` requires
+  ``CAP_LINUX_IMMUTABLE`` in the initial user namespace.
+- Modifying ``FS_XFLAG_PROJID`` (when ``fsx_projid`` changes) or
+  ``FS_XFLAG_PROJINHERIT`` requires the caller to reside in the initial user
+  namespace.
+
+Error Codes
+===========
+
+``-EINVAL``
+    Invalid structure size, ``AT_FILEATTR_MASKS`` passed with non-mask struct,
+    ``AT_FILEATTR_MASKS`` passed to file_setattr() with ``fa_xflags_rw_mask =
+    0``, non-zero masks passed to file_setattr() without ``AT_FILEATTR_MASKS``,
+    unknown flags in ``at_flags``, unknown bits in ``fa_xflags`` or
+    ``fa_xflags_rw_mask``, invalid inode type for the specified xflags,
+    incompatible attribute combinations (e.g. DAX on fs-verity), invalid
+    project ID or changing ``FS_XFLAG_PROJID`` / ``FS_XFLAG_PROJINHERIT``
+    outside the initial user namespace, specifying xflags added in or after
+    ``VER1`` without ``AT_FILEATTR_MASKS``, or clearing a value attribute with
+    a non-zero field value.
+
+``-EOPNOTSUPP``
+    The filesystem does not implement ``fileattr`` operations for this inode,
+    or userspace requested modification of an attribute not writable by the
+    filesystem.
diff --git a/Documentation/filesystems/index.rst b/Documentation/filesystems/index.rst
index a556084c8858..71a1ae852e5b 100644
--- a/Documentation/filesystems/index.rst
+++ b/Documentation/filesystems/index.rst
@@ -28,6 +28,7 @@ algorithms work.
    dnotify
    fiemap
    files
+   fileattr
    locks
    mmap_prepare
    multigrain-ts
diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 9ab182dbbd73..d7b489807afb 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -621,16 +621,20 @@ otherwise noted.
 	the end.
 
 ``fileattr_get``
-	called on ioctl(FS_IOC_GETFLAGS) and ioctl(FS_IOC_FSGETXATTR) to
-	retrieve miscellaneous file flags and attributes.  Also called
-	before the relevant SET operation to check what is being changed
-	(in this case with i_rwsem locked exclusive).  If unset, then
-	fall back to f_op->ioctl().
+	called on ioctl(FS_IOC_GETFLAGS), ioctl(FS_IOC_FSGETXATTR) and
+	file_getattr(2) to retrieve miscellaneous file flags and attributes
+	(see Documentation/filesystems/fileattr.rst).  Also called before the
+	relevant SET operation to check what is being changed (in this case
+	with i_rwsem locked exclusive).  If unset, then ioctl(2) falls back to
+	f_op->ioctl(), while file_getattr(2) returns -EOPNOTSUPP.
 
 ``fileattr_set``
-	called on ioctl(FS_IOC_SETFLAGS) and ioctl(FS_IOC_FSSETXATTR) to
-	change miscellaneous file flags and attributes.  Callers hold
-	i_rwsem exclusive.  If unset, then fall back to f_op->ioctl().
+	called on ioctl(FS_IOC_SETFLAGS), ioctl(FS_IOC_FSSETXATTR) and
+	file_setattr(2) to change miscellaneous file flags and attributes (see
+	Documentation/filesystems/fileattr.rst).  Callers hold i_rwsem
+	exclusive.  If unset, then ioctl(2) falls back to f_op->ioctl(), while
+	file_setattr(2) returns -EOPNOTSUPP.
+
 ``get_offset_ctx``
 	called to get the offset context for a directory inode. A
         filesystem must define this operation to use
-- 
2.56.1.dirty

