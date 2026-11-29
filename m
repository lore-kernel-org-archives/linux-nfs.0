Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990268;
	b=A3CR+VhT2qWF98icgzAWObvPgA/Ja5CnVb8/I6KXOTXQiFX4IOnhyeFN3Eac+wlaLy0A
	 LhQ8IFhcC/pjEXt3ydYXUvvhRGLSQx7Hti39ExKb8Ie4jZ8zN7dkU4jrZOWpb+cOZEIa9
	 JiNXiTndDJopxrck053Hrfi6aIwc0cuXW+AhtW0wU7UwmTmZAZ5XGBgyeU1sHqA9lO+xJ
	 IC+n2Ok8B6rLi8axXnNc7WvHDPAXAjqRBD5CVA44QLdKiWHV7dj+Q2vBtxwoKoa7hbY9p
	 MIJwIRTUd6K0YdHIalzZNIMXnlqeE4ovKwl2QCwI1D2BOcd9+1gtfUsYMmeAy5XkNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=bZFjg6dE72oXC5ALV5vnSrvdg5mWzYnofmPGdf+YwXM=;
	b=pmJLVEh577ur+bfHsauB9OV85M+M7AfprPMGjRDPDuJbBK9WcF0F7795DpvwCLTsMYMO
	 qCkFWM2ZogV4kO3e+WTqSX3ZzZ/KPNhzUMcpTkTbMy/iHzLMhAQ5KR2Q/WypyWgO4M9If
	 NFd/cBjBkqnx/+uYWTrH3j6E3FnpQIqoe8+PxdrWtiPx0U/6jqQwY44J6YKheelgqZ4Q4
	 DxJdUsRBi1vyKabji4xw/BtGQoGbfezxv0XOdKuScAADnhat2dhT2JywPfG2RuB24TIWo
	 407QW3vI0iyW98uXMRzBT+YxH9n42O51zvz6pN6hPjtEBpIdQrYum4N9jlQb6iLoJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SoFxoH;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913D0606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SoFxoH
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71aea92f666so6322888eaf.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990266; x=1796595066; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bZFjg6dE72oXC5ALV5vnSrvdg5mWzYnofmPGdf+YwXM=;
        b=P1SoFxoHbmVIbWKKuV2fUYon5Wu8lWOy3rTpWU+0VeAwAbxhr+P50RC2vhW2yx2QwW
         AakjV/SU/NPwapjLOUYzqozWQASb6E9Id67obE1yU6P3oMaQ5jT/oB7dmwfI13FQETMF
         NOAWt3EYh0wEKZ6eF2AjaJAPMzj3hbQuWT4TOTlV/EdYEpdhZfdmq37rr3VwKZruzoJB
         C2TFZvZ9eS36bz3nB3Mo3449P8EoM6WAO6Q7+xT+pbC1MpIKYFHHQC3LlSiu7sG8QiC+
         NqxXJAoUMXIQd7ZWsMfUKnVtkzq+uM8qCZVaF3sGSeK4IqOpsNb5Lf3RN7T0tOPy/lT0
         RQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990266; x=1796595066;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZFjg6dE72oXC5ALV5vnSrvdg5mWzYnofmPGdf+YwXM=;
        b=CDFUFY7832T6NrBrxp3IeeDnUK63aRW30VV7WvhaNixedmkzTFNkHx/HXZtv7n294R
         owmNimPlTAWljVL+KhJxpo5pYOhqRDwyCBRpQWncN5SoPQGhF5P/GJeJW2Hs58RvjYPW
         0rUoJjNZ8YSLCq5nqu3gwt9pCoiMO2gIsoLVABmn/Lo3QbkB8YaC/x+I1KdVxiyePZJd
         W3bIOA0RNk5U+1y//sG51j6nIPM7XjlGz9J1loQ17y7z6Kfw+Q0Qq2iM1ylrFuSNno6G
         apX00hcabJM1zvW4isNUTpVLj7cOwucwUkBOgr58nTR5j8MJCJrK/tOTnZo8C682feFm
         fXHg==
X-Forwarded-Encrypted: i=1; AL+hErHwUnP9LxeEVLg7All9o8F8jiYPkvaYP7/FlcQ//a5P+o9A+B0v/e+E+IlmpU7gKmwT/zyAwmWXA/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UxOP/bLzotvnKbCZfAoeEDDRSIdfvtsqEiCguIHQamcTCbK/p
	eH7rH+qVpioH3uq3AM+lQwdWl4qptSysmYcURAoVKCHetPcXVGhZ0DA=
X-Gm-Gg: AZFdTZc4tIS6Kl5DdgEKQjCh33iHC3K4uLAXudDQgz28gLKBbWUTuzqyHCMpmdnUDGH
	7RnIXz3pWjOTg1IBvI80XFs3YkbyCwf/SAThd4HPyTs0gtM5OS9vGTgzA2EKbnu/06R5RqF/14R
	3My5ACZyAF88XNSM0dxjXV2lnkq7vtVgmGr8YJN4gpTDxVIzSH0niQKxI4MSsiU9lOAyKMv5KX8
	8UOZA4An8ZAEIuVV3gME0VDUxGVPM0YfVjediOQk50DzqYFwUbG14bUnod1B5IoCWUmtjVE04pb
	88FnXl8RzA9dYHeF5SFd81tValuA+0tzlzeUQYqfGNJuzIyL/WKdjKNoJgMjPX1qtvB/YRlwiKe
	J1ikWaf5z7OYtypb1b9MgaU4qX5z6WJfbpDDiS/kYR/gh9+Z7bLrpmhvy0sx8LP8fez8df0UhfV
	EDF/PYgQDCVAPVsCw77QxgcuFL5XVZbgEchYWgxgClVE67ujcZiVGeZDbb+YzvwwyJ0WSY40pWQ
	QSU9yL9e9JRgUvpw2H427eCIWMc3cl3TXMrrKiE3i/1FOPEXMVP9gVv1UADy1hT06jGJdLZLt3u
	C5z0X/KG/mTA9YsZ+tchdjhl+NMnSN38chZkCh8aAr3INaIXZ1gn0l3zKYC74bmtvSiDVZUzjI5
	1NpemtwNQHS/dcbtHNCZIY4A80CVOXvXga0YS6d81ldrEFgCrywsTRaaKcHhsdT69s14gPP3KwB
	f2y8DTgLpXqIFJNbl9902NBEbAEJZDqzPgWg==
X-Received: by 2002:a05:6820:16a5:b0:6e0:8fc2:84b2 with SMTP id 006d021491bc7-71b3944027amr24654506eaf.20.1795990266440;
        Sun, 29 Nov 2026 14:11:06 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm29213515fac.4.2026.11.29.14.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:11:05 -0800 (PST)
Message-ID: <0b99226e16dea2d70010668a95c4a405bd5d2018.camel@gmail.com>
Subject: Re: [PATCH v3 10/12] NFSv4/flexfiles: rotate LAYOUTSTATS reporting
 across a mirror's stripes
From: Trond Myklebust <trondmy@gmail.com>
To: snitzer@kernel.org
Cc: anna@kernel.org, snitzer@hammerspace.com, linux-nfs@vger.kernel.org, 
	jonathan.flynn@hammerspace.com
Date: Sun, 29 Nov 2026 17:11:04 -0500
In-Reply-To: <20261106182105.78611-11-snitzer@kernel.org>
References: <20261106182105.78611-11-snitzer@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 06 Nov 2026 13:20:58 -0500, Mike Snitzer <snitzer@kernel.org>
wrote:
> Both callers of ff_layout_mirror_prepare_stats() limit a report to
four
> ff_layoutupdate4 entries, and the scan of mirror->dss[] stops when
the
> limit is reached.  On a mirror with more than four busy stripes,
every
> report contains the same four stripes, and the others are reported
only
> at LAYOUTRETURN.

This isn't a bug, but is "reported only at LAYOUTRETURN" accurate?=20
Before this patch, ff_layout_prepare_layoutreturn() passes
ARRAY_SIZE(ff_args->devinfo), which is FF_LAYOUTSTATS_MAXDEV (4), and
the scan starts at stripe 0.  So LAYOUTRETURN also reported the same
first four stripes, and the others were not reported at all.

[ ... ]

> Record where each mirror's scan stopped, and start the next scan
there.
> The index moves past each stripe that gets a slot, and idle stripes
do
> not use a slot.  So every busy stripe is reported within
> ceil(busy_stripes / 4) report intervals.  The values and the encoding
> do not change.

Does this hold for a layout with more than one mirror?

[ ... ]

> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 4f27b1ea8b621..5c61d32a7cbde 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -3136,14 +3136,21 @@ ff_layout_mirror_prepare_stats(struct
pnfs_layout_hdr *lo,

[ ... ]

> rcu_read_lock();
> list_for_each_entry(mirror, &ff_layout->mirrors, mirrors) {
> - for (dss_id =3D 0; dss_id < mirror->dss_count; ++dss_id) {
> - dss_info =3D &mirror->dss[dss_id];
> + if (i >=3D dev_limit)
> + break;
> + base =3D mirror->dss_report_index;
> + for (scanned =3D 0; scanned < mirror->dss_count; ++scanned) {

The rotation is per mirror, but the mirror walk still starts at the
list head every time.  While the head mirror has 4 or more busy
stripes, it fills the report.  The new check then stops the walk before
it reaches the next mirror.

The 2-mirror striped write case from patch 09 is unchanged by this
patch.
The head mirror's stripes rotate through the 4 entries, and the other
mirror's stripes are never reported, so they are not reported within
ceil(busy_stripes / 4) intervals.

Would giving each mirror one entry before any mirror gets a second one,
or starting the mirror walk at a different mirror on each call, cover
this?

[ ... ]

I've dropped this from my testing branch for now, together with 09/12.

On Fri, Nov 06, 2026 01:21 PM, Mike Snitzer <snitzer@kernel.org> wrote:
> From: Mike Snitzer <snitzer@hammerspace.com>
>=20
> Both callers of ff_layout_mirror_prepare_stats() limit a report to
> four
> ff_layoutupdate4 entries, and the scan of mirror->dss[] stops when
> the
> limit is reached.=C2=A0 On a mirror with more than four busy stripes,
> every
> report contains the same four stripes, and the others are reported
> only
> at LAYOUTRETURN.
>=20
> Record where each mirror's scan stopped, and start the next scan
> there.
> The index moves past each stripe that gets a slot, and idle stripes
> do
> not use a slot.=C2=A0 So every busy stripe is reported within
> ceil(busy_stripes / 4) report intervals.=C2=A0 The values and the encodin=
g
> do not change.
>=20
> The mirror loop gets the same dev_limit test as the stripe loop, so a
> full report stops the scan.
>=20
> [jonathan.flynn: read dss_report_index once per mirror, before the
> =C2=A0stripe loop.=C2=A0 Reading it again in the loop skipped stripes and=
 could
> =C2=A0report one stripe twice.]
> Signed-off-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
> Signed-off-by: Mike Snitzer <snitzer@hammerspace.com>
> ---
> =C2=A0fs/nfs/flexfilelayout/flexfilelayout.c | 15 ++++++++++++---
> =C2=A0fs/nfs/flexfilelayout/flexfilelayout.h |=C2=A0 1 +
> =C2=A02 files changed, 13 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
> b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 4f27b1ea8b621..5c61d32a7cbde 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -3136,14 +3136,21 @@ ff_layout_mirror_prepare_stats(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds_stripe *dss_info;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds *mirror_ds;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 __u64 read_count, read_bytes, write_count, wr=
ite_bytes, ops;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0int i =3D 0, dss_id;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0u32 dss_id, scanned, base;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0int i =3D 0;
>=20
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 rcu_read_lock();
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 list_for_each_entry(mirror, &ff_layout->mirro=
rs, mirrors) {
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (dss_id =3D 0=
; dss_id < mirror->dss_count;
> ++dss_id) {
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0dss_info =3D &mirror->dss[dss_id];
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (i >=3D dev_li=
mit)
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0break;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0base =3D mirror->=
dss_report_index;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (scanned =3D =
0; scanned < mirror->dss_count;
> ++scanned) {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (i >=3D dev_limit)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0dss_id =3D base + scanned;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0if (dss_id >=3D mirror->dss_count)
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dss_id -=3D mirror->dss_count;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0dss_info =3D &mirror->dss[dss_id];
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 mirror_ds =3D rcu_dereference(dss_info-
> >mirror_ds);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (IS_ERR_OR_NULL(mirror_ds))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
> @@ -3167,6 +3174,8 @@ ff_layout_mirror_prepare_stats(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (!refcount_inc_not_zero(&mirror->ref))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 dss_info->last_reported_ops =3D ops;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0mirror->dss_report_index =3D
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dss_id + 1 < mirror->dss_count ?
> dss_id + 1 : 0;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* The pin holds a reference; it is exchanged
> out only
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0* under i_lock.=C2=A0 Put in
> ff_layout_free_layoutstats().
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0*/
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.h
> b/fs/nfs/flexfilelayout/flexfilelayout.h
> index 69dfdcfb9664d..a08b08f33ad84 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.h
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.h
> @@ -108,6 +108,7 @@ struct nfs4_ff_layout_mirror {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds_stripe *dss;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 refcount_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ref;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0report_interv=
al;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0u32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dss_report_in=
dex;
> =C2=A0};
>=20
> =C2=A0struct nfs4_ff_layout_segment {
> --=20
> 2.52.0
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
