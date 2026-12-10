Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909724;
	b=5Ky7uadYb/StjuxQiD0R9FS73ParF4a1cv0muaxaJAvqcucwCYURK+yFzdMRMWENe8Lh
	 r5YwD9gjPn2HL2NNuPOGtu44kcPO34WhlhH9ToBO6pc3J4i1E75bVaPswfGtOvyNG14gc
	 xB+FT06OeD/WdI79Bdv0mieLm7obit9Ha8Hmv0ZLyaA/1QKBZBOoHVnfKuBxGXcCjxopg
	 +VZ0D2DkmiSWNnQ/ZbAsVrZp3A8HAc1+TDWv4L1b9824jQh4tkZRoUL7FWz50d72AVGPP
	 PN+1IoH6XliD6Kj9oB72wjxs8whaa7UjV4MMM6Ky/8aXH8AdH4l8ZXyd2S7zT1h+9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909724;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/tQkHkEJiiQHJxhnG473q1ySwNy4LoL68f2YpbJqwRw=;
	b=F2G4NGysriXVNt23cwRLVmKW8U6L6zq1J+LWK1gy0c2PAnuI+E5DFzGFR+HihV9Y1o+j
	 g0DDIM/kgSx8Rc8ToDOE8HrLN2gTelrj7DFdA/TuF0QTkZuqR+hgk341Ia5FAL2b4g+ug
	 pq9pTeZr/7k4lUcLfUOh9O4yxtW4Vw3vZ5PqpXgbtUaI+st44gTTkHoAlpUxEEq7JfEfF
	 k4APoClcaPtmSbYhbU5Ut/AyO+a8zXkZe9oDA2CNgOPaRVZH5U1ZjdCIo5oHECa8+QsNw
	 MyF5QM//3Cb56mEeoS7/EiqAUabHkC6PQex7xzVy8B5ACA3CmedIozaAOeBsfw+XqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahuSj8Xl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2DD606A33B;
	Thu, 10 Dec 2026 13:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahuSj8Xl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC271F0092B;
	Thu, 10 Dec 2026 13:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909724;
	bh=/tQkHkEJiiQHJxhnG473q1ySwNy4LoL68f2YpbJqwRw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ahuSj8XlSIrPp8i1d+2AYxurJsWeMjEfY6Vvkgo7lsV/U6miNQh1bhDJANA+rWbcv
	 4plDyDAOFxHGlckIIMt5i/5s4QWAy/YPksjTPUKzXYzQtHAoETOcV0M0OXlPR8bzp7
	 0pDEUMRCcrL9WtQZqlxgoeQAeGIO1ybIKwyVvJ+ajRMwdBsQYdr+jj1dOYGnoQdSEV
	 Ngx4VydEbGHxdzSzhGJBHOt2vdacNOxtkSk1nUhfEafm463qqUOW/D/t2BIqeXKqaS
	 l+FS7Ze8NR9KlSK0knLEPKkCV0m35ri/Bpq9XjPTvlsH07qsCSXCRNjQpgYV9Ypci8
	 hKdUVuCxJOecg==
Date: Thu, 10 Dec 2026 14:35:17 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andrea Parri <parri.andrea@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Anton Protopopov <a.s.protopopov@gmail.com>, linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, 
	linux-nfs@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
Message-ID: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
References: <20261205143944.45754-1-parri.andrea@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205143944.45754-1-parri.andrea@gmail.com>

On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> below.

Yes, that's a known problem. I've been describing that at LSFMM, at LPC
and on the list multiple times now. We need a generic bpf solution for
this to annotate locking contexts meaningfully.

LSM hooks are called from all kinds of contexts. Whether the inode is
locked when a hook runs isn't a property of the hook. It depends on the
caller:

* nfsd calls vfs_getxattr() with the inode lock held shared
* getxattr(2) calls it without
* in path_link the source can be the very directory that filename_create() just locked
* vfs_link() never locks a directory source because it fails with EPERM before that

So with a BPF program like this loaded an unprivileged user gets an
unkillable task that holds the inode lock of a directory forever with a
single link() call.

I warned about this.

IOW, any kfunc that takes the inode lock from a hook has to know the
locking context of every caller of that hook. A static list that
guesses it based on the hook can't do that.

d_inode_locked_hooks was already wrong in the other direction which is
what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
just means the next report will be about the next hook.

I repeat: We need a proper solution for this.

These are kfuncs so we're free to restrict them!

bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
callable from an explicit list of hooks where the VFS guarantees the
locking on every path the same way bpf_fs_kfuncs_filter() already does
it for bpf_inode_init_xattr().

Everything else gets rejected at load time.

Song, or someone else on the BPF side, can you please take care of this?
