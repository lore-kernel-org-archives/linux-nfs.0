Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577347;
	b=2YGm1etGItC10M8EUW0k8At/yVuRQGuE++nVo5EXiv2E8rXlA2dKTK7YvAAbgpuEjtfq
	 TvAdwdd4ma30IeRLXesHliZTRBkdApAuzvTRIn26E6davYEvYwQz99Sjeq0HRBDDXKHHk
	 jHGrI+dOWjBJQp6ic+WMOd1fmH9FVYmtAjbuMOm9hlzcJWscHRB/RW8ngU50XBiIMGI23
	 GvTSH12tjy7J4nAg0oEgy8AjxAodhMu7hQmtLDYfTfaNq8Ii8jFuPpq/rIEPkVLYQZQJa
	 QlnNP5uHP1DW25OCqp/Pvwb7U34f6+h9W2mjthEV6i+g6TgsgQyZJ957Y2V6j5MbQ8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
	b=XRSEVH02QlB/95zgUKkIlmemaN8gvXgQzXeLJr+ugAag9ojsQyscATdSFh197Ea3G+dk
	 ALvNhWCWK2319LqJj5uVVhBXKjpquztvv6pqUIuK26hA1MO1cUmcSIJcgZovHVO0aJ6F5
	 00i5qynmuP/7oCwKlz9ljPZe5IrSqWBpbQ7Dyg6YJYs233nRfHrTJSmPclPJEJPE9o9K1
	 i7Wk2D8ExU6D+vt6ty2YTc35Q70DSFo7QdxSx1w+S8GTaaZLJwjSNAsXTFS4+P+G7Qpev
	 dykrly7IqC1TFPTOgoxSHFF32AeUkz5nPD3w6Gbq1falTZeHuKEmJ52OCOTrXcsSBqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC15606A326
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC15606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3128827a12.3
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 09:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577346; cv=none;
        d=google.com; s=arc-20260327;
        b=En+KN2QchQqKQ2kmiWofFHziuKbfZ2CdUeRLgXMa5SsUWmJN+glP2JLTEDLUK9bD9N
         CMRtkBGfDluB2Ob81iSP4debrqJniPGQ0MyBGcu4CAO4bbX8eNMPo6AIe/WOmNqb2YF/
         F5LXKHvaREkgeAkN0y+mUrqekqRSpCx8/ocP9QhZ9l9c2+oDPDcgcePJNmlmWJmE1QhK
         tuiQmD+LECrr54cia7/vq28/Zx/jUHHiPKA8HdQ+u+y5X8mkeusByEzeHOV9v3I0TH5y
         hNN5zieQ2ya28W2ZOVfP8kMGOOGgtGfHvlnyg0b8CicPGLOM4yI6iIgCzlqM1UqHrVYf
         LV+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        fh=iHRI+zt85MpWhsiz1yUrz78buYr92jGI66aqJUsJPiM=;
        b=K9BtFFsi4A67UbqiemwT/Z0bEYxFaeZ2a/pmVj6G4V175UAoL+R3OgQm3Q/USuonPy
         7Nt3vFPsMF8JJtKC4KYoi8fQUH0CgTtG1qAHPJpFkTTgZRdnTrwcXsxxDi1g89Q5DF3g
         ehGiR4WzukXzrK/GURqLXGCAAMO1iryCcLYB7qpzAaQF44YIaL4fAmE1rXnsNm0MU+PR
         CG6X/pRiRKg2Ii667NW/ScyrgkPqv45eG7ihMWaTUsnafExKa3PMUWUhdyc+Y6QGEAi8
         pMKO9t3sPayHH58wekD1KKpaXZ9LijqzpbflhRgRR5lHuqEN0gh89hQP7VFXBFyNwWfm
         qCzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577346; x=1797182146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=Wy+1GQlFtnP22VT06xCrIJhajv0RFSmXHPxSf145uGKpb+3t1bFSW7xxtf2Ys24ZCW
         tXYdm7qEMaGMmeZ50vfYY5n/MxSxqZ3jvtA64s6HvbhIsqgjnJBjIgF7lYTchttxsuUD
         mVupgY2vkhZWF7zNZOLU+6dmF23l/6qZ6Uo1Kq9R3yIBfoUW3t465Q5pzClc86OaOTFO
         +wObEqpnVs3TWmQWcYfwnXtEpHLgxcJxSmR98b6T2epKBP+/ndcO+bIaGygyoTc6FwXi
         NM17CzI8keX1LboCaauT4NCZl7T9r7bCgWTcyH24OKgBQEVUwVsy/beUSk7U0ML8FblO
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577346; x=1797182146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=UG6VMYneT2m4+2GGOWG9LvtNUjacbyuoEesw3EnuESFQEJfFy9GbQtpF8m/XIbvyOJ
         15R6OIMVfLcLzW9wsvmuQYsje+8HewgHNpFSh+th7IPuc2p/AcyPKH1D6Nko9pj2oqjO
         fD9BJynpau+6MLyBpglI1rmLdHYskXgN1vUs+PDNn15npnNljxoz2/PUIPn5TDjft+tL
         5I0whfgWSzuS9uNKzF6lqWLj8EyDqcZ/AkXvj3t0NwV2ryyU1RYF9l5Iw7hnKwNW4vAY
         CdAp96g7naMCPxy52bSTSAVxAqf2efG0n+A3EPtFqOZAdZ/M1wqE/BmMrtiQjPqRYHre
         9nCw==
X-Forwarded-Encrypted: i=1; AL+hErGavhDvhCieTFCLVQON6M2k+ca7dSMpJDGxOugsEMEj3/sx3GkPa4XBF8WvVnvvrfr3GorbKnz5g5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn6/mPzosdPs7+skybDyLgYJ0OMebPd19FnmMaKTp9yQdHunn+
	AvfZntp96ziWiRoqm6hvKr6txAi3jaul7tQUApTDfD1STUNeqtGi+hDd+8Sg+foArnHHxhSgMJo
	jM8Y2lThbe33N+O6++SPLgckzvoNa26A=
X-Gm-Gg: AZFdTZclEYKteC2xM5paSURFHN8IMVJHMbrmqdJDDL8tABj3NXCDuDQz7gBG6L1CdzZ
	08y09Cdrfqcu/uL/xhNAoTKAQx2rpmfP9T+va2sMz0grL2pdq4RryuuJYXTKWl6QNIN1OQuudcX
	e2aYkeMB7ct0jOxk33DfNdsvnPzmwXB9eZ3/v3xEPYAQDpkUFt6zZw3t6Ssx8Ev+2I7Ur1KCHtg
	1XBCEk1fm+TZMK5JCo3t017J5MnV1BNoDZnKC5qqCb75QCDdkL3okwf+2RsWgQBHqoodXsBEn9h
	BGN/tWc8DQkffw6D+QwG6eoJ1c98A5bhyF79XyC5mf8QhHxVf5px139iHxE2Cp1eS6WGwlmJGyj
	3wfNl/bwOrw7QIkO68vujRh0JZYEofYldJnFLuKTi1WpIFlCEM52wloURbX89DE6W4xVPvA==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr3886839a12.6.1796577345348; Sun, 06 Dec 2026
 09:15:45 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
 <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
In-Reply-To: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:15:33 +0100
X-Gm-Features: Aa3M54o9AvVoCNH6cv9_eQwrNDLaeR_gpkq1pr3kezJURnnpBfbsdq_MejYlfAY
Message-ID: <CAOQ4uxhoAFGTdE3TBihYuR7jfLjqAMpZ-4r_jBf8GhoQCQ8F7A@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sun, Dec 6, 2026 at 3:18=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> This is a follow up patch series stemmed from [1] and [2], splitting t=
he
> >> _mask change for the fileattr API into its own separate patch series.
> >>
> >> The series extends the fileattr API with xflags masks by introducing:
> >> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> >> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_=
masks
> >>   selectors to struct file_kattr
> >> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
> >>
> >> These masks have the following semantics:
> >> - rw_mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace: specify which xflags it wants to modify
> >> - ro_mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace: ignored
> >>
> >> This allows userspace to not have to do a RMW cycle when using the
> >> file_[gs]etattr() syscalls, avoiding possible race conditions and
> >> simplifying their usage.
> >>
> >> The series also introduces the missing FS_XFLAG_PROJID flag so that
> >> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> >> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> >> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> >> any new xflag (like the one proposed in [2]).
> >>
> >> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> >> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> >> converted to the new mask API as an example. Old programs will also ge=
t
> >> these new flags, which should be fine since xflags were made to be
> >> expandable.
> >>
> >> Documentation/filesystems/fileattr.rst explains how this API can be us=
ed
> >> by both userspace and filesystems along with the various semantics (it
> >> doesn't go into *too much* detail though, since that would mean writin=
g
> >> the code itself). The rendered page can be found at [4].
> >>
> >> Please also check the specific patch comments.
> >>
> >> The series has been tested with custom xfstests [3] (generic/816-835,
> >> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> >> quotas and extent size hints), Btrfs, and F2FS.
> >> Note: these tests were written by gemini and not manually checked,
> >> before sending them upstream (if needed) I'll have to review/rewrite
> >> them manually.
> >
> > v5 has "conditional RVB" from me on all the patches.
> >
> > Good job!
>
> Thanks!
>
> > I think that for v6 it would be good to upgrade this statement and take
> > responsibility for the correctness of the test coverage.
> >
> > Fully reviewed, fully tested series is a good candidate for merging.
> >
> > But also an invitation for more reviewers that arrive late to the party=
 ;)
>
> Yes, I can do that.
>
> >>
> >> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> >> (generic/832-835 above) when using a masks filesystem, I haven't
> >> investigated them deeply yet since I would first need to understand a
> >> lot more how overlayfs works, but the robot's report is in [5].
> >>
> >
> > This comment is (hopefully) stale?
>
> As far as I understand (aka the bot tells me), for the bugs reported in
> https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:
>
> Bug 1, 2, 4 and 5 reverse direction are fixed.
> But 3 and 5 forward direction are still present.
> ("only the mixed-layer copy-up edge case generic/835 remains until
> overlayfs gets full mask support.")
>
> Bug 3 should touch only ovl code, while 5 needs some VFS part too:

See my reply to patch 8. Overlayfs should not report has_masks
for now. that will fix bug 3.

> "So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
> defer mask conversion/validation to inner vfs_fileattr_set() after
> copy-up) alongside the overlayfs changes."


As far as I can tell, Bug 5 forward is not a regression and not
specific to masks. It is the same issue as rsync between two different
filesystems: attributes that the target filesystem does not support
cannot be preserved.

Later on, overlayfs could do better with masks, by advertising as
writable only the attributes that can be set on the upper filesystem,
but that would be an overlayfs improvement, not a VFS fix.

I don't know if we should be adding this test, but since it is not
a regression, it would not block this patch set.

Thanks,
Amir.
