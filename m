Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=vDLrvcFVtVEMFPiIWvPdVM8EwGiGYUbIzR3TkWGJ4Qqo/8uxb1A26w0xE28Az68XWVwo
	 teh+tooAHgMqzLmb/ivr8jEGCqFhsdOYnHMh0WNFQfyJ3nZkimeePUDIzdCh72EqgX1wA
	 IcWqlHbcRpTjzXrsveWGiYxoah3ebptiPdq/JAj5Cj1qvCWEs7N3rtRnvYcgfTgUwEIp7
	 q7f4eerBj5fnsS2dPPSFjoKZTD1udxFiizIubF8/VPg+joP4NBhSP8APMYaq8Q5CiKu6P
	 /P14Xu2GknqDnbB8iFXZ8/CaCQFwWzOkYcj9WwSgyUEuL3oPt4nrJupmWYbsEPBQWXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=NeuIm7Fj70Q7ZCZqtGAJYNa09NBPi1FsaXSh53t+S0r2Kv7Nwxu0WMNomHh4cti73YVE
	 8v4+kFdp3VTd8pKiEUztcwPcvspSLuoNE0WLhyszO8e/AmAMNBwQ4F0PB3MWMmQ0wleqy
	 oKYXLZm2ucrhJkusEOQKnVnhFoG+5BVYvemBNe1ZlJ87YHg9GZqPLgkwTKOza7vs0N/t0
	 XuAYwV3ScdvyLKKKIefSXVXQRZcWQNWABAIZdCWWWQ3px1bljDHtPk1hCeqoXAxf2Civg
	 fBBcH7rB295LqrNB1jYMPsSqqx2lguahUc7cAm0Iq1nz1STpNfX2SUx28motXxn5pwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23289606A33B
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23289606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so834992a12.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=Qdm6JgGYc3UsUoyXy5s2S/A/NjNmxWLzRnPznoOcL7RvEGQYBMMlUKJ1o08VWi8+RF
         9i81w9x1zKaa7+uVyg6uNtMd9crQ1SCASlTqbF1/tkgcxqrDqsiV4NoX7LqZ/EbLlpyG
         dijXElmMwwPvBIR5RRwwyuxdTeOem9/olYuuWDGNq6XbWOlx+0hX6LBTrQVZypaB/eFO
         k6SyVwU6BVyDZHLzRQA4Jb23ViqR1nQRrS3tikT5GjzitJKznCCpgzCOfwn9/FHysqAU
         7GzzgUOx7QblIEoYq4sK5Ts9wd8sCSC/6Futcmst8PsNaSRXax+I5mC4z3kd9ZKQFrkh
         jIHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=lH8Z6dAhqcyC5gX1kwmH2q0e3I/Unss0TuvVqHrjVBk=;
        b=jIZfK2jMvENRTjIwm4wviMSjp2qlgIII6dVR0YpZkgpy2pH54jawnAM3Q0pGKOSvqB
         szNnR6BIpJesRSDOacFayggNkFe0Le/r0E6lR4KUcecGUY/57fP9OAWg/ejqedQTRKqz
         H2FEHrgy0s8U6oule9uy1z0SJqhptdnTjGr2lXuHthidkTYklUh/NdM5hgTlahxey/XN
         I9DDd2ujs7Tj8IbIO0aRaLtJFPbIoDI0dRMo04BfeXEULP+tiB6ed8+1MhJDHTCkBA+Y
         5nebQGLkjDyl95rHyoRY2t+q+0YWAgDunhMvu6p88ISnRp8O3yMlOthc9skn5MN/V0ts
         i0JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=iOE963CgkL1UTR/OojqY0sdt+FzZ790WEKFAElDVEKPk8ruk9fBDCRxksdQm3biDht
         6PQ1HCEyVhfw2Php422Sz193R05BAJxvbjZMSbxAwEe41gup/rLJV7PKXyJma1NvXWP8
         5lQPvCgxTjcT7PZEq6SQjdFaeGtxrS2MziF4XShaO/s7ZKkQcSPXMDFhp+e2mKptP/Q+
         wG29RlCYF/rd4k6kWlBTQIrNGAJuz8H29uKpm14C5/sxHQ2fn8hahGq/ixJLGnf8GLEw
         FidRH31iGHsVJ3IX5+tGJeyQ92aI7se8V5DvnhUtqGk289bV4DpzbYBahG5w3xnusAYD
         jp5g==
X-Forwarded-Encrypted: i=1; AL+hErGZd++Tqr+qNSAYNqF5qP3FDRxFNP2ackzxyJu8l9xCHI37PmFV2EsgPZxL5asNcIsPU10JQ/q8Kv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wWrJelXRmmERC7im1HI2qJ5J/1t56mOcyhqqTR5lZrX46C5N6
	sKZejYJVcWF2xXk0RJoM8auNJKa37AS4pAdxIRXMhmx5tZ8WLbhCDmBlE5HcY7aZtFtqHkH2Dxy
	e56APjJu4xh4O1PbfZG7uUsmAj0+np8Q=
X-Gm-Gg: AZFdTZeoMrfDInCMHKgdEoVqwc2+Z47s/4IQkNEY09pvrfYRoTqRU3igiBeCumb0H2O
	rrJc/lwUPrDoQsQIbrcp1pOS4PqvCJmTabtv3yPBl1RyJiwWDKKX0CrAgY5pxTUnAyogvZcuy7E
	SCkdksfDX1p7Za6U4emS57LLQB7x9ibCpDQQwgqO+Yb57bZep+oA7jdmDxf6TYt7YrhdB599SPt
	zR0dZ5O8pHjRiRPyn9u5P2TG0VPBLvHE5CafQTisVWt0EhVIklZ//y1+Zkhd+BZ7nF/3Zl3TQcb
	CMoP0Zblb7QNYv5EaRUZbITF4Wsjw1YTTwSmhoLgpNQsaHx0CmkZ2d5PDEg4JHtF+njSw7SGzsX
	aM1Fm8pYkiykHcSBtYvGodD6Xqt+4rrSK5WHPlCzRT6avvXXb2x+BqpDN6c38SMYWDsciZkeUS4
	eVkbBxj/FR0OXWo40=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
