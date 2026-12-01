Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=AOTchfec10FkLLcg1N3LlTRda9iY3cEJuABaW07zKYRHxzHA1QGCxxfMQmflXMOYvF1I
	 xNGaOLLxMJ2lI5TdoF+p9LwUi4AGBjV4VGllplavkDSRSufQJFVC6rJXkZriuuYNAKPic
	 B7b/Th9l4dp2UWyyj5Ja+2oMYiyXwDFu6hmjXi36QgFyHbqW2z6+KCh07m/cZ2HGTAfWH
	 n0qN3OriquO2439eNHBAIbHCi4RiAlrBcphRHsV7DtTE7DBrMJoowcyXDvSmhWlY5jO+N
	 UJ8JF0mVnrqG8gnLPfRFGiT8HK/9S1a2FvuBVKXgUvJ2cvvLKXSZyO1ArwOkcVbPgiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=Sicl/5XAU5d5Xx8qhvui6NjMIq3PKQkIGlCr+i+SVpF06Zj3+epi5rXduLW0F4FSCqbX
	 r+Ruvgj7EaqdW7qmDAf5l1kw8yXRL7y5Z94dZTSOgrqUhYn7j0TC8HLq1jagZ9xUDtG/0
	 cC9a+cIFO5v8h3zy0g2vW/Tfec/AyzYw+9UZ7q7Z1NkuZFm6j+SR16r4fNFAHW4nzY2zp
	 k/or/1Oo0QRt7rITP51LzCFuHnTj1z66UcTUJf0+FH5p7cjVYUe9xYAaWiWasZOnXFoCk
	 2oMVv4Nj2fwHAZnMbHaE9YN56xQG4vAhX45oSVCXXxfoOU+npof1wkWh52BSt6o8L9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222B2606A32C
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1967006666b.2
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=dr/T4Ls7wbFa+MCK2jirYKnUVdlngmGfTuidNshjKwCXaQnoS0nP5B5rpwV6bLn5q8
         4rfz7RJE3ZNa0djdRp5CRuehj3P0hccrAnXMgSHPX6S/D7cUsTdME5Q75OT2mXC0c2ag
         4/KhNURnV6q2pIa4aTMPNp7YW7SwJWzLLDIMPE7RBN+MHKcNsQQ9xZxb4++02awAOFsP
         I0WIiVG4XLsSp8O2u2TXHAaozakrgIC4yLC2WCYKNIhDeooqjeNjHiSL9zZDpaqVKV84
         x/OSyv6TLltZPH/98EvyujIxyoq3hu9NBJFCMI0CD87iSw273G3KtcH68Uddm92Kguwr
         eAOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=dFnmtQewrWx/as/d1cOOt0jupzzNTBXreJ6dQh+yygM=;
        b=DYR0FVPmHtjH0QA2gkeQQNIuZrCgkJJjptGGqw7lbdisqTM6tHsHIM96dU0MogqQEo
         laY5/vf7tnkNOhSbKj4tiSDJfcFzFJ8jkavhJexcBEgHKk/fru5dt7eXj+P6V0OWOzKP
         yfLIK8ekzrfVk02uyw7IZpsYSxO0FGQqOu06Mu2mlhlk8evHrdxzNIxFNFt2+su0NgHx
         OkPpCDhzjyN0Hmg6OPTFU9R3SCTHkcOTilRP/Ekn9YShkQmMlVZ3Da48aXlRgTi7hcAX
         pMxNomHkrp8erR5qec1aWtGlei/fFyZR7757L26OqykslZf7FS9n/SGGkuD3Sf1Vvb9C
         GQgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=psHtTglbaJXPnt+n8SvOFNz+WlynPOKh+U0nMIOsNRxuguW/QOoGL4SnxQkm18lwUy
         WWhqJ8AfSg8O1CScOlJVcQRc3lkem4x5jkE8BxXZu3Vj0/pLFo3Sm1I+21mKxeaS0yDK
         8KvlMIeBB5OFe2xhVkxT5xsWAbYxdspNkJo8Sbn3W77hHu3AlmMc3gDCWu3fEvsNerC0
         qDFdYiCJA4ClXDBXWNCK8mDsjz9ZfZ4tyfdfYSMtQ1xFVTk4kppxgU1/kMzoHYidyvqx
         eb3vr8KZTX+/xLVCiQpNNvxW1Uqbt5osRRQDl/THPI83YQiouuzn5FqVTDqPIWrDhnZK
         rYNA==
X-Forwarded-Encrypted: i=1; AL+hErG+ELsUHuX9A3kqD1hLs6CI62BULGUpD3tLJvK5NtNFZKII5qhnRVB1d+4Y6E7muoSgeNhZQCHLcpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jesk8DWyDYrRbUJQyW8RrfOQqhstILe54Ov/bD/D4qhCQZvxE
	TQ7UBk3frGjgypSR6gCG23Cm7ebByLZECRw/AaN614/Ob8q860uPpNEfX/IP8YZKhuYZ5KHN/63
	gD8mT+6nn2twENHK3cijeWrXJ3ZH7q/c=
X-Gm-Gg: AZFdTZfScKn/gnjlGI6R6AcsQKGZnLHCo8osdVPiW8/YzRIwG7tMkdVtwGLLoQ0TfWO
	M4Futf4yXr75wYpwpjS/XH/bnVY+hnu4UGqShzwc2VAQMSbWGDvY3jQcaJBa4o7FcCNyVqR4ISI
	y30Tc9sT2/iWHQYiOnNiA3+wnFOHmUDvjpGo0rhCjR7mnFS9z60GRXHDRxVbtYxs1IoYWZ8c+LV
	Dl01NiLp1/kSyDK9JaxrW5cUHbKpKMFK7zS8D2IQZqs4BivNhbNxwP448nLWWsjFty8biIZVVUL
	5M8w9Q5lPRcrA9Y+YEX3lmBOuZJtGhdrocfMVJoPqe68AoRyqZGFzFtzdVMYIWpS2fBwN/03eBV
	E1T/+LU3SNCi1LLGcsRFUnZ0oWcSgFfZD6SN4WN2YLLeQ5llTCBsLXwRs3DDSGibafyf01447KQ
	tl5MnjWZx6nUyDyDY=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
