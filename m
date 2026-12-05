Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481593;
	b=ZWmAQa7oZ8j9cQucwxw30EyzFvgZ0kk6pti9SmKxeCFjwgNs+4oUCWHWqiCSQSyn1zNQ
	 ldqxPox81m80KJsynRr3NbgD3UbMmU5v7BvDkN5dpd03wzBROgUUPl3teZdNN9h5HCdkx
	 aK+yps6MwRAKQkLJSAEyAZMfLCaRVX8MiRbAAemccNLuCWMRvw9iZxuRpisFaWetRx1ei
	 2fyci+QhIJoalHW2px1XVGFr1lDHh7AsmGBjy44gTDtgjTSh9cgek+E7mdZBOt+6wvDEq
	 eyyEnxDQmN4z2YLPWlJFCTB+8u7AYwOQVUrJ9lzlwF1a9ot20mhpm24bU1lRqk9ausQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ooCe6YOpabAFRaYuJ+5qsDqgtL42BbAZ2l1qQWxmMC0=;
	b=p6rQzyVt2Ea3qrYy2lifmy+B/XSgMZqFYqUuN2Ilza5uaL7HOQPcdH3RtlcqPvDu+y8u
	 ZkgHaz0YwL6OFYhipuxRLDuzLQ8bQCWEm8W5fxMAwjrmrRDqTOQglxf3cTTZ1lJv82eym
	 npmHby77w/2TowS2zeOYxmueEbGc3J2gLzzDJrO2K/jaYY7LRofbSGta5nhgcGVE/Ff6G
	 /08ukbP7KEzOmFnUnLxTrlNzYTO8zV0e629nu4mPEXNF/n2oEhj/99vtZqizk1KrE9/mO
	 XaiVC405Ldj097KnW+D35kM3FQd1X1xM1+e/4nBXIn1B2Df+OTofj4xIgGu5ZTVlUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JErJhSED;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1964606A330
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 14:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1964606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JErJhSED
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17040565e9.1
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 06:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481591; x=1797086391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooCe6YOpabAFRaYuJ+5qsDqgtL42BbAZ2l1qQWxmMC0=;
        b=JErJhSEDamuEycieVfIibb2ASYT+EjSTHCe3PtwqpLv44mOeft4aop/ZkVu6/khKra
         7q2GFYDiOwvPO8owOio1ryKFcqQZ9jizSW8DXI6hEooqfxYDu4DS53jO1NJLudmQRlCn
         sylU5vzD+5L4ODd0hdCgCAH8SoGbOTmCEiLi+ezwfGFnqiq+mmEQNQRMpiwEo3F8mu9h
         SQgXCiisRMKcqH10Lr6zI+AvGZ9z7nczVZXhVvYck6B7HiveuHPwFWRhZeUJxBPkxYrK
         mkyfKM1sIjG3eeUFDs1hGLhexsrVm1hV3C00OqusEC2eLTjCrxspkbSs6DBDQHCsOGUK
         wB8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481591; x=1797086391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooCe6YOpabAFRaYuJ+5qsDqgtL42BbAZ2l1qQWxmMC0=;
        b=TCpi561CbAcFuXdedKwffWEZ1oJt1+5QYYV5xpSRYGaV7N4Dst4WgVpBmSZ+ITvSiS
         EdVV6hrchK3brs4I88hWfj9j1WjnLnBoAPVKHe3ST2OKrQtmK4X1PYCuE486qPKYxHxq
         h3R193xsv62mW6XTQBKr8TM2+v975ZZvcGTFZdhCgsyrLJ9cjLsWnxfuPZ3dTNlbIwBf
         FKWyN4mpIDlI72OCyh/Yi5pxa2x6ZQRD9C62EsWhO8EaZtcjFSZFt2t4d6a2EypQt57t
         Skc4DfLvfSsGXb78rjoBJpd4tElK+vkQ/jHJldLsBgZNp6rYkSHdHFt6dOpXALKl576O
         Xnpg==
X-Forwarded-Encrypted: i=1; AL+hErHx3qazW2KfzcNOtFmkMCxkQfd8xGe1AxzWxDcTri65fpn+5DYtkr7IBMIMKfbva0i3pfz3bNx4t8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z874k+0kJjomIxD+MuJCdYi/kX0xCogERmfCDqRHbZZmt5thu5a
	JXuqe5UAFbh5SnnFON7ogokegrZDwwz6ZzLgvmheiVb87XPniaOQ+j9u
X-Gm-Gg: AZFdTZf4iQCh9ho/EslMds8l4BW17/iWyExqamGveeeb82M8GZfuoLq5+MPW9IT8sk/
	r9HIpSUvdahUfenYqDYu3S5udkrFF2bEafKCDmJAHx4etQiACpeeHltQPHbwx0WqnXLfXQT9y9i
	IiUT/U1bYUZiJLN9jnwXPMkdbnVjd3u4yID9A5TLuwsXVNKdwS3n3sZKQfEksa/kwc45bMeG4l6
	T2oi+mCtB5D8ufKhAzEkx31MPQ43DARP1hierBsXh1A6t2CgdP1bvPTisoNxH5SqVSzMjASwQVz
	ELcujmwyEEUljWz+efPqHII2tjcZrC6+9HUZ8Nlit5jMKu5aEiRqRj1fbt8mKHWu0/Iq8D77o0s
	TWOkV8BMBZj7+YFXG4YoPI45Msf4WExPZRGaSJZzx2cEvYZp5vcicpUB/ZtqZJTC10EMCY2RWOK
	K8XU5C0uAzcsn6CBukFKeTAzkXk/55AnsYPJRWMi8msDR7aKJcee8heRzeN6ySFdyPSl44HFCcj
	7ceY07/9eX+Xffrj9N3OIZcY48O5rlnxy77Dl2oX7WA/9xcj5ZmTSh79PXexHdAaqlinJwlr7T4
	osjcfZNEjN0ZtPhXJF+Hfa9A9NYss601jgMUibtyMmG/XYD/XqaW7CGC/IXffZmI7gVzzZVclsa
	er+mE4Jf1wu6fFBR52naYCrsSLNo=
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr95758405e9.28.1796481590894;
        Sat, 05 Dec 2026 06:39:50 -0800 (PST)
Received: from andreayoga.localdomain (ftto-lindb29.fastnet.it. [195.96.196.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm131732215e9.11.2026.12.05.06.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:39:50 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Jan Kara <jack@suse.cz>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link and on inode_getxattr from nfsd
Date: Sat,  5 Dec 2026 15:39:43 +0100
Message-ID: <20261205143944.45754-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
calls bpf_set_dentry_xattr() hangs the calling task in the two cases
below.  Each case reproduced in 3 of 3 runs on each kernel, with the
program and commands at the end of this mail.

1. path_link, kfunc called on old_dentry

link("A", "A/x"), with A a directory, never returns.  Run as uid 65534
with no capabilities and with fs.protected_hardlinks=1, the task stays
in D state, also after SIGKILL, with security_path_link() and
bpf_set_dentry_xattr() on its stack.  Two tasks running link("A", "B/y")
and link("B", "A/x") in a loop both end up in D state with the same
stack.  lockdep reported nothing in these runs.

2. inode_getxattr, from nfsd

getxattr() on a file of a loopback NFSv4.2 mount never returns.  The
nfsd thread stays in D state, with nfsd_getxattr() and
bpf_set_dentry_xattr() on its stack, and lockdep reports recursive
locking.  The same getxattr() on the file's local path, run in the same
VM before the export, returns ENODATA.

bpf_set_dentry_xattr() was added by commit 56467292794b ("bpf: fs/xattr:
Add BPF kfuncs to set and remove xattrs").

The bug was found with the help of an LLM, which was also used to write
this report and the reproducer.

Reproducer
==========

repro.bpf.c:

  // SPDX-License-Identifier: GPL-2.0
  #include <linux/bpf.h>
  #include <bpf/bpf_helpers.h>
  #include <bpf/bpf_tracing.h>

  struct dentry {};
  extern int bpf_set_dentry_xattr(struct dentry *dentry, const char *name__str,
  				const struct bpf_dynptr *value_p, int flags) __ksym;

  char _license[] SEC("license") = "GPL";
  char value[1] = "x";

  static __always_inline void set_xattr(struct dentry *dentry)
  {
  	struct bpf_dynptr ptr;

  	bpf_dynptr_from_mem(value, sizeof(value), 0, &ptr);
  	bpf_set_dentry_xattr(dentry, "security.bpf.x", &ptr, 0);
  }

  SEC("lsm.s/path_link")
  int BPF_PROG(path_link, struct dentry *old_dentry)
  {
  	set_xattr(old_dentry);
  	return 0;
  }

  SEC("lsm.s/inode_getxattr")
  int BPF_PROG(inode_getxattr, struct dentry *dentry)
  {
  	set_xattr(dentry);
  	return 0;
  }

Build it as repro.bpf.o, from the kernel tree:

  make -C tools/lib/bpf
  clang -O2 -g --target=bpf -I tools/include/uapi -I tools/lib \
      -c repro.bpf.c -o repro.bpf.o

Both kernels were built with virtme-ng; "bpf" is in the resulting
CONFIG_LSM:

  vng --build --skip-modules \
      --configitem CONFIG_BPF_SYSCALL=y --configitem CONFIG_BPF_JIT=y \
      --configitem CONFIG_BPF_LSM=y --configitem CONFIG_SECURITY=y \
      --configitem CONFIG_SECURITY_PATH=y \
      --configitem CONFIG_DEBUG_INFO_DWARF5=y \
      --configitem CONFIG_DEBUG_INFO_BTF=y \
      --configitem CONFIG_FUNCTION_TRACER=y \
      --configitem CONFIG_DYNAMIC_FTRACE=y \
      --configitem CONFIG_PROVE_LOCKING=y --configitem CONFIG_STACKTRACE=y \
      --configitem CONFIG_TMPFS_XATTR=y \
      --configitem CONFIG_DETECT_HUNG_TASK=y \
      --configitem CONFIG_NFS_FS=y --configitem CONFIG_NFS_V4=y \
      --configitem CONFIG_NFS_V4_2=y --configitem CONFIG_NFSD=y \
      --configitem CONFIG_NFSD_V4=y

Each case ran in a fresh VM, started with:

  vng --run arch/x86/boot/bzImage --user root --cpus 2

The output below is from 7.4-rc5.

First, as root:

  mount -t bpf bpf /sys/fs/bpf
  bpftool prog loadall repro.bpf.o /sys/fs/bpf/repro autoattach
  mount -t tmpfs -o mode=1777 none /mnt

Case 1; the link() call, made as an unprivileged user, never returns:

  sysctl -w fs.protected_hardlinks=1
  setpriv --reuid=65534 --regid=65534 --clear-groups \
      python3 -c 'import os; os.mkdir("/mnt/A"); os.link("/mnt/A", "/mnt/A/x")'

The task is in D state, with /proc/<pid>/stack:

  bpf_set_dentry_xattr+0x38/0x70
  bpf_prog_5c3a9b6ead487187_path_link+0x55/0x5c
  bpf_trampoline_6442529122+0x65/0xf9
  security_path_link+0x39/0x60
  filename_linkat+0x232/0x2c0
  __x64_sys_linkat+0x55/0x80

The ABBA variant left two tasks with the same stack in each run:

  mkdir /mnt/A /mnt/B
  python3 -c '
  import os
  if os.fork(): a, b = "/mnt/A", "/mnt/B/y"
  else:         a, b = "/mnt/B", "/mnt/A/x"
  while True:
      try: os.link(a, b)
      except OSError: pass'

Case 2 first reads the file locally; this getxattr() returns ENODATA:

  echo x > /mnt/f
  python3 -c 'import os; os.getxattr("/mnt/f", "user.x")'

It then exports /mnt over NFSv4.2 to 127.0.0.1 and mounts it on /srv.
The writes to /proc/net/rpc stand in for rpc.mountd:

  mount -t nfsd nfsd /proc/fs/nfsd
  echo "-3 +4 +4.1 +4.2" > /proc/fs/nfsd/versions
  echo "tcp 2049" > /proc/fs/nfsd/portlist
  echo 1 > /proc/fs/nfsd/threads
  N=2147483647
  echo "nfsd 127.0.0.1 $N d" > /proc/net/rpc/auth.unix.ip/channel
  printf 'd 1 \\x00000000 %s /mnt\n' $N > /proc/net/rpc/nfsd.fh/channel
  echo "d /mnt $N 9218 65534 65534 0" > /proc/net/rpc/nfsd.export/channel
  mount -t nfs4 -o vers=4.2,addr=127.0.0.1 127.0.0.1:/ /srv
  python3 -c 'import os; os.getxattr("/srv/f", "user.x")'

The getxattr() never returns, and the nfsd thread is in D state:

  bpf_set_dentry_xattr+0x38/0x70
  bpf_prog_5c3a9b6ead487187_inode_getxattr+0x55/0x5c
  bpf_trampoline_6442529050+0x61/0xf9
  security_inode_getxattr+0x34/0x60
  vfs_getxattr+0x7f/0x150
  nfsd_getxattr+0x7b/0x220
  nfsd4_proc_compound+0x2f3/0x800

  WARNING: possible recursive locking detected
  nfsd/98 is trying to acquire lock:
  (&sb->s_type->i_mutex_key#9){++++}-{4:4}, at: bpf_set_dentry_xattr+0x38/0x70
  but task is already holding lock:
  (&sb->s_type->i_mutex_key#9){++++}-{4:4}, at: nfsd_getxattr+0x64/0x220

Thanks,
Andrea
