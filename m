Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=qucX4R9Gw375DeKUUhlHKWsG+E8wk/b9FKpMKF6Xo3lYOAOLFTxwIM002n1fnN/K2auo
	 XvaWZqBkfE12AVNvm03R2osP5ORa26dDs6I4r+8BilNLkHb7joGoYuHesX107XW8XzRI3
	 fJBrDwABv5r0g+eifQxGGvaFHmWRwSvyZtdZKfdoqi4n3mYH2pJWL5QEGhKKsbW+A6jRu
	 BsHO+pKicPohdTScz3RYQYKvrwfpBnHtsX4hg5tWabkftDaeViaMpcZNLOZTf5s0Utmtt
	 /wRex7S0QH0vUTUs+cnDUhKKAQAiD07bbJ/F7MA3avxi7nV5Jz/S7szS2b+jd0UkS4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=keQGt/Q3bH1Ha8XO1SpEa3iyID6oq7Uz1fX534zTNffCU3nCNcrMc9LCqb3smSMW3mSn
	 Ji8u4CJwdxO23NPjhKF7tQPtLXpFN5U/XtgbwEAVd2KLSxDhH0QTsHPoyfFZx4yw5Q1mJ
	 jbIHxBQ7VCD38O7hKa9dlEqtWnKswykwVSiFLNWE952J8U2K+xeaSGy69rDWGFB82DVJ9
	 aYzEYV0FQQhY/n3rXeAVoi2JQU7POqzlIim3nBPi04jl0XG136YkGNL9Xhq7qsrKS9wwx
	 cZW0rfR9WxdSe7cfBJkvjSgZMIaJXN2MPXJ2W4NkDQok4HGej+fDeENQwf7GQjB035g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91418606A329
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91418606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so14379215a12.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=YdChF/rNvapuWmspP2wGMMj+TAGh189/FnGSyhm7oN59hn6Go7QS9WFZnPoKtEeyYi
         R2Fpn0TdloYY+8uoDpSPOPYgYgyXy3Ao9SCjd00RcHnW8y9laJPOK9/m2YswPQ4Jn1C8
         LHNctrpS/ooRs0EnzOUXBrEfTdD32VPvJ1W/50bmIszfFURo4adp3MpBwQ6ErqFajvNB
         tBrMMktheJkl8Z9a8h27aRTYXB5TjkABcYo/cvvRKypiTBWYyKLs6CgkOmFVo7pdy6vg
         bsNrK8O4F4xyBV4Saq5sZH0G5OIJ10zV6wYMCSOTvLROO7127cKcaDL1/b6NTLP3J97f
         0rlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=kSoFQ44qANRFE/Fp3PHG/IYDrqXsSPgAo9g4wO9SJbU=;
        b=cKMX7+rlPwbOc+qipeaojMyhlP3lRKKczlEo/jBMd0uzl/xliJiLsLeNTd67sECQ34
         3hj/6WKou8zLirRoIl4QS8jrwkqkfzU/7fzapvGYawxDfSxILfDh+kF/b6PQ/LulMq8w
         ZhzBwiURYEWyetBfN7zUOvoqWXoIsc665g+LBy9t1N93oQsOfQtZh/xNt0TNCuyJlIiD
         rivgSHbRrGUNRhv2d75HuNE41vJ03vqRQi3g2yEnv/EP77sR0qT2lwDdbW8siT4nepcS
         1rg0r5eRVG/8Ibn7TxWXAY1VJ3Vx4o3NkWN87Kj72epiF4RvKWAPyM7LK07I8fFpwH1K
         QCQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=MhvWz1Fv2vi810IQqfGq1rDmbWYJnjX6YJxIM2EOf9832LSxMWeACMqUgY6rLMi9Lv
         885fBocIIU55kGx365NQOtLRiADF8+YpHG0pTjXYh06/ZqnhX7IjRqK3YLG1Q3KI2Ute
         SKWrcjT3RPUsqlxXFzx7fWF/z0Q6m1/oGQIgksIvU+aZRfVR6KbEA2kKoVk0CV7OIrHi
         I8Moq7MccyoRMsFP7Zep3akto0JBZ2PEY+AjJddnvqclmdfd00njg+N1AsJdguVFG2Kx
         MA5IiSyMbg6qwDveEl0neYunPlz038yI6OTrJRqc89v0kcO/hGdslxfLvK9+RgyuuOiI
         OlJQ==
X-Forwarded-Encrypted: i=1; AL+hErHBZUkw3DAA85nG38zhXBMp25gjmqU2ZTLkjf5Xljk+D/P8pHe6jA4tfZN7z2AXr4WEv1ecj0e/wsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4eOjH3uJkn8Tk0TWdGzIokSplp8sLMLPmfTYimsFgMtqY5AyJ
	OhK/K/QH39sjbc2jQXrnDYLvtabMd1r2seJfScZRc/e11ippjPZd1u3qX4AC6Q9KwNzBDIRaXgN
	Bb6kCMC4ahbgqQEdLhLO0+szEWIO7of0=
X-Gm-Gg: AZFdTZcmo3a8hQmwOHNDSnefvcRPpp5U5dQuoZpL5HT9ALUmNkefuRb0ek6BbgAoPlT
	POiH+PBFnJmhkd0gech04pK0/xhwCJfJGxJdDNCcY1b3ub1A4RQJAfFLod3ihRMudIdgCVjkjdr
	T7YF3sdpRB/qaDB/SOS6qwlBGXHbEE38VEYHlJo4fHZLKPt3GWiY1Ajt2hlpAfdSPSc5XiNZimR
	NgXr3kgJY1TuZAPNepjtTXAi09r3Stjp/Rvlo8Le4PlFsKbUZdxONfTJOuA8KKXnjGj2Us6yC1x
	NRYl63MzmuwyAY8y7yuV4emS8nG4X8e3aL382ahrkYtiZcs59rvUAVrxHDTVEOf6ibZkf9dcyD8
	cFMa5k6Xov5l0nJJOR1XtN1E0kRlVYY+C7mPSTiv7uSbG4b6Lqj7B6V9ssbzlFRxoLKf+yg==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
