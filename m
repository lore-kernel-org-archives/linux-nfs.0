Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911675;
	b=tgCRbIYg/qRIoM9AZYiCVMzm1K1dTo78xGc8Z+ok8oSYr+/dDdTsAdfzbBqeCjM9iZT7
	 nCM7mD+kIgHjazMoIxNPl0h9cMlpwqW0aOMAE7O8k7JIIOyOkcORE03vLOHYfqPoHOz5R
	 vGsRI4+FUfu3vvGRVI+5VWqDO6rZm8/G3NJCOT0pZH/TDATxNS5jM6PGwWtTz23Njd9Gc
	 7FW9FyCXCS0rM0MywyiX83aO8AaLi9ieZZRaHVbnsK+2SLrzBnwiXzaaW3JX6+XLWmNGw
	 FuBMyTDxJlPsEw1kIbgKILx2dW9+qcUTiA5oVLYKLyGqkBYptM23Sxb8vOj5Z0ZVbOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
	b=huxBfcEtEJZQdOJi7tSx/PkXz/tknbNKxeqkGDjcSME8ek7W57cRn6CR2DAe8l4m/b/o
	 axRLcjJL9ufg7QOTmeEr7sND66Zm5BoMd+tx5Jc008LsaGs6JwdBI3XB5m2Tikhz8BRig
	 RAjllv3NaCZU9qZ9Sy12ceKYtmJrJ+g1diocnoMyqyCzgcnkpgCK4+n3sx2iu2HA4B1lp
	 XoES5g0utnhHcIDmmaeUPHL2kCEK+GLt2Pk4Z2I+xhnx2Pg5yljzu5xAbrlQQnqS128Xy
	 jvS/6OxVBlWqAMjj4LjmQWFu9RDfe0dPgYUzB5Yd5JRl0ou+ZO+YxuSAbTqkqw7VyCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vco/KLV3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A547606A32E
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A547606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vco/KLV3
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4ea3c5afaso4864247b3.1
        for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 06:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911674; cv=none;
        d=google.com; s=arc-20260327;
        b=Hq88cvgGCDF2JV7g99CZ87Th89SnhcmzVgQKB9uwgP9/gfvvJa4b6nIEDfyyQOcYPI
         paWp4b2Q2mif0iUcBx9kfU0Z3b3XVX5LMKlM585XLNOrnmDISLEv5fXylhQ1o8T+fdAQ
         Luawl8u+LieWJF567QXwbE1YalvXMv+HjLzkoa3sFQokJfcX2tNqEiQ8/Z+AequqGpRR
         C1EyxLriCP6q2gQu5U8xZUR9ZYNXBsmTHfZMKknJCj7aacS7hbh07Q9pPICFdBrCQ3sh
         ulZVoVV+6RkADpym1+IWxK3hAEckN08X1CMwA1S1AC38juPSoInWhdi0q3vdOJscKXuh
         TBAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        fh=Mjs/l1KEcl56F9a2F0EMcv4SZ5s8gfvOCY7glfbnezg=;
        b=StoR+90m5p3o+5ogq60P8+AMqqymyA7yLROGXpKNekPVIjlBCjBVztM+MKA0ZboZ0l
         Qw8nIH48Lfoy3DDEYR+awf79SmsKgoy46RoRj9t/g+2AzfQiMwvi8hOrH5qvKFhF6+Gx
         pbi+f+0YEtgH8Plt/U+ra7yQK+Hh36G/ffhzHYOWI7/Wp1/nzt9ddGG/qYFoTjUbAWQ5
         u3DSrdTevFUgLMFbNrrfWDnqmEWIzwmZ7MppIqw+kRDGZ4apVKBxp+2DDiWuPi6cwNXX
         HCCOPRDEuJJgkGamEv1pZQV8ELfuzFfmJxS3vUzRWHlDhxTXlAVJFNO2pdUKBqPNrbJy
         u2eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911674; x=1797516474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=vco/KLV3zWJiRK6h2SJeGC+FVa/liriJILuKFLfMAjYUXtLGpKjglQ8CAC8Y5oML4A
         cLufWgXgaFrtZrSaKBh244II/g3tVeV6Y7hTwINuit+CDiCCC/IcXRFOMC95QgWmNAkX
         thpykcvBQ6zYL9Ct78CjzlW37SaEXpkLh/r8my2ZnNYZ+S6Oxq7M/hNa9nulWdGAceKu
         iEw+k8/4YI4d5Smk982/MTH371cTLiV3JdEmRwGt19s2E27TDTE8IHFLfZDUxMSMDCW1
         gfIGczcMsM/KXgNqNtrEYrQxf0ImR+zDs7geb7VJCYfVPDuvvQc92q99kp5IWmYPqc+R
         U2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911674; x=1797516474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=T1GgkTdvEND+dSS7XIXf3s5mMkiYdwl3y1cE181Ndw2slEhtk9oqbbYFgVw0zweRYg
         U4fbVZQFZnR4go9tkL8RlHxustzRvUizVSmgHf3hwcsbyBrNY9k0yD0hnFoN6ez9YBbC
         v8xaSs43hFEBqcj0/65TWZG/OWuSxe+5VRQL0CVcGsYZuJP0cXmhAmWMtQ1O55pa38+J
         MLEX6zRMmly9AnU4uy83LzLHLR94V1onAJgflwxcgrxEF4Yuoa1SQo799tGNhXr3fI7c
         3Npc6AsMD39grSTsy/F2v3nvyWUoW2uyEvyflo3CLJo9qOKsl+ptnxptEp+Pir6/U/Bu
         9WVw==
X-Forwarded-Encrypted: i=1; AL+hErHPuIb3nse25GLvOoO05uVTPe4sj/tv9QojRvf9EISiwdbM5W4VVCwLn0KcrPYgqHeBPva4TD1iTwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+txOjDfOVuQkcoIlvoo0temSBb7qKYxsR5Oj1TCqoEkn4zRNup
	WrHZ/5OoiZWzLmyx2amFPK/y9Zbdl+RG4XJvQpJSOb0egwATtrJWMRuP/aCxm7qdeVayMPtWh1E
	6gwDipELn8Sdqb85oZ//3uia72y6lou8=
X-Gm-Gg: AZFdTZesB+BOER83UcMDPXdFo7/Q7Kv5K4vGJ5Ke4vcqtR3NqxmFCZ3Oq1k5gF8YMx5
	3BHQZY48g7mUDC+DFA8Xn7XDUgUaj7qxejKi+3MbKlVEiWaqHKebLpyPduwx+rVK8dwyX9GTLUV
	2vWYJYmRdKADdJqbraXlDc842yUNUQtBV198RTxfjKLpHlMJgCvhfp15lUvCd6GnAfxLKcRPZhI
	q8pJE+SY3hXbSNojdhunMViBarSHug9v/gZxMq3fjElOkC3E8rzqpQncDZkoo1Md5Epu/2FP8Dj
	404j93qT+a6l2y1dlQki6DfhLjutiyQ/tl756vF0ZMMEVrh4AC6vVK2KypnT7ApGAfAYDuoLUR/
	4kQAlc1DfLEMsoqM5ekqwm7h6h4eB/INyqZf6Aw==
X-Received: by 2002:a05:690c:e3c2:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b7358e7859mr26820457b3.1.1796911674391; Thu, 10 Dec 2026
 06:07:54 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205143944.45754-1-parri.andrea@gmail.com> <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
In-Reply-To: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 15:07:43 +0100
X-Gm-Features: Aa3M54py5V7Dx5Cv4pm7JncY_ANiUyU_fY0Guh9w6eS9ybDVyvggannDckmHXdg
Message-ID: <CAGn_itz6nf_LK=5PXADYESs0VqVfj9ObWQC9tNQSjsNfiB5-Ew@mail.gmail.com>
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
To: Christian Brauner <brauner@kernel.org>
Cc: Andrea Parri <parri.andrea@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> > On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> > calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> > below.
>
> Yes, that's a known problem. I've been describing that at LSFMM, at LPC
> and on the list multiple times now. We need a generic bpf solution for
> this to annotate locking contexts meaningfully.
>
> LSM hooks are called from all kinds of contexts. Whether the inode is
> locked when a hook runs isn't a property of the hook. It depends on the
> caller:
>
> * nfsd calls vfs_getxattr() with the inode lock held shared
> * getxattr(2) calls it without
> * in path_link the source can be the very directory that filename_create(=
) just locked
> * vfs_link() never locks a directory source because it fails with EPERM b=
efore that
>
> So with a BPF program like this loaded an unprivileged user gets an
> unkillable task that holds the inode lock of a directory forever with a
> single link() call.
>
> I warned about this.
>
> IOW, any kfunc that takes the inode lock from a hook has to know the
> locking context of every caller of that hook. A static list that
> guesses it based on the hook can't do that.
>
> d_inode_locked_hooks was already wrong in the other direction which is
> what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
> path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
> just means the next report will be about the next hook.
>
> I repeat: We need a proper solution for this.
>
> These are kfuncs so we're free to restrict them!
>
> bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
> callable from an explicit list of hooks where the VFS guarantees the
> locking on every path the same way bpf_fs_kfuncs_filter() already does
> it for bpf_inode_init_xattr().
>
> Everything else gets rejected at load time.
>
> Song, or someone else on the BPF side, can you please take care of this?

Daniel and I will take a look, as we need some new hooks for shirudo,
and we will need bpf_set_dentry_xattr at some point soon.

(Related, I've just sent [1] which, hopefully, avoids locking from new
hooks we add by rejecting non-read-only kfuncs from them.)

  [1] https://lore.kernel.org/linux-fsdevel/20261210140734.994655-1-a.s.pro=
topopov@gmail.com/T/#t
