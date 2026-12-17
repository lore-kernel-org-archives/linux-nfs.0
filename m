Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514237;
	b=bOOT+xbaDVmGEMMuHYKfuOuwjCMNByEN858KN7q+D3zGvaO4Kmbwdp1gFOrY5XQm3k2m
	 hL1dmPkwUM0QcOGVDv55s9Ia0vtsTjyU/3HFUi7z/b5zg6T/W3UtZ1c7jLF9qkinCNKsU
	 4sE513e6++Mm/C1OcfFqoh8M/pW+nFx4O4YVHMsrhf652oPtVazB9pDAu2sSYRrCQzEfS
	 i1a6HyNettMLU9p5HGL16NfImuBC2Fi9WpmiS/dwfFLkSZculThOOyh14dckWQfh9CxOf
	 r/xj+chmI8nSq7FdmBr9k+iJXPXgA8s45c+yM2YxQ0gNDQfSbrD/Lti+uwMxFftmrlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
	b=k6tgZ26FnF+ndebRnbDg6gQCvSx1TtM+u925z4ymIzqXI2XJWHdN21LxeX3tRVrsSWOo
	 IQDe6O+GuHwZ7ve5X2/XAud7xM4w/yPtERg5pFcNwosglmYu3giZ755gA0dhJjtC91iEW
	 th2cq7sNQhU/uw2tBqxYytOB1uQvHH9AGwP4OYwLE3hpQhqb22IZHFMW3dBKNp5NPIj2J
	 nphQ7UeDkCcYSXvd8YLrfy37a2+VRn0scDl/QHcgEXwYcnjxB9KRCgif29saEGKTQ2VPN
	 B6J8qq6uBXiQjciMIx4bYyx5sSqKf+Q9OBkn/2rlxVi5lsazAiBspujGFNze9zUgOcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/iFSt5D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AFD606A32D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/iFSt5D
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1152617a12.2
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 05:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514236; cv=none;
        d=google.com; s=arc-20260327;
        b=Gt2ShfyueEwKvAGk+lOtuExmcz2+SGJ6UJPYG0MnWPH4MsYM+Fh7cmTVmHKfvnlUfS
         lKVv8wGKJ031lIgq1l9PdlXT9ZD4RBSRrcyObupAmsDiniL0EKrE3UX5YINKM4Aqprws
         5MAnLwCVtZbHoi5znv9rxynffTUkk6w4viU/Cqx2KvmRd2EqfIkxDUMoWqSYDgiwP/Yv
         l3/vH2alPuNeIc4cQBzvYKmCiCeFlkN6qnlxqXi+8mddzSb33UeJRByiKDXEFQYITHYW
         OgIT0gtPfIdIvxAYpFEMmU4F6fvcdSzW5wwboAJNb5rzYq/9ooEKLoa89PqajRUa8XQ5
         Qbtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        fh=fakFJd5rrl89yrjDUFbfslrPCxXpfHMO4pBFt+VnkSQ=;
        b=N7WbonTd+YHHaQ2Ikgvc3c/bnIie6vhQGmMhNwiarIFNgE9zIP44dhhbYjZ1akxKBQ
         RALlSfcmzM6WBVyiYw47vagmO80OhAr3DiZjMqENLzUqb1pTUNxHIPxg3GzaU00C6f+/
         UGW4H0kKrx6w6951GuBCTVJmngZoqDvYyDD2vKlZfYs1g+iOxe07L6QMn7lL2WizRiMP
         OO/+fNkwme/XxEsVq9xxvVynpzcq3ON5i8YxF1/99IplaLQNHDAE+Fmuj5QuI9RWg68w
         4e76tMkRJNWWoVYzH2Rm65hSaJXXfVuEDh9+eni06m0w8GaqpXPCdpHzB5oVv18DVo86
         nsiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514236; x=1798119036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=J/iFSt5DoTOIBMEiHw4kAMG9Tk+A8zlyfFeVI8C/o7ItBbDfPkZc7V3Dj4HVz+LwNR
         Xyc5B6SiRAZpcomU7FKD3KSP/ZkAiM2a9VavYrGVgj2teuXnRTv5gg+UpGWLsGV+zzgd
         fBQcR0qOwGqwPXqtSdlQDMZwqZo35jGke/hoFdBuFtXt/r9ydEckWwzVzpYAwHc/baQ3
         LAhd+/Nn+Szcz7rKq3MJRoZ1Y37CrIL+XTfB3N8Jk6tItf2X+YAGwYnFHd6EdNYT2LiT
         JjG1IUTVaWEjy/ttg0ztl6123ozGOik9/+YLXfsbhnrZFL7faQdHpxbhIoeavxQwm2Qz
         u7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514236; x=1798119036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=A+POJmuF/176h50s9ylrzGVKX9iacjgOZQUk3RCe1l+DA1oaL5DWEcFlyFma98IrB3
         87b8PWbgFehQ2M3kmLsYnlX+QI6VgHspwVu7WPonUVdL/t77MKhruO7WD7SsK/as2AHT
         y7xPW2cEc6al8F5QrZTjev6XIWnWZc19ntNwu/gakSyFjgMsRfrX2mauOfq/fJkCim7M
         CFIug+Gght7J541LQkMLmofjXMtF2g1s39ztVkqjPhFmXgaWo6Ovd5B8mOAjQhza2P3e
         A2GfClitquRuZfYEq6Ac6+RDwrlji0cgmHi8G/Fw0FTfVqX+I8iZmEbpc5leR9o8YKyx
         CSUg==
X-Forwarded-Encrypted: i=1; AL+hErGd8bze6TZnA5YeELJ/DN7ra8AMDpbv95J74nDDEfuoZubPpjmzo7Xd1ZXTAKrqtKczAZWiI6ZGJas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyk0GdLTkiX8dp68JRunz84bBf9vDK8/wrUxMRgfmZk13CvySS
	XqQqsWMzPMqhY6ILVLF+oH6R+mTxJ70uF/FnSg9XmXwgGwCuZ9kHVGQ5u7hjN4SirYatjxXLF7j
	uP4Gjisr8DN744Fm2eVOj/LQEpX/6W0M=
X-Gm-Gg: AZFdTZenTRAaU4MpiJJbL2EfDsjtzSIDLjJVlCO3pVpc8Ir4F2k4gxM2ZaaSEEMZ4gk
	4lOewdmimJfnfAzHez+Z6lEeuDAEQkun2Vo1H+TCsM6j1AJZBSCdT9QYLir2PpRAHoxAz4UtQT4
	5gjBWxQJUUQg7/0zzeBrs0uIjyV2AegU8xU7u2vtFRjT7iTlBXmoqS5omwjMBJAmgj57CQtfz6p
	xoQOzg4LDEE/KivMNc/YGUhjuVtfjGVsq97Y3U23yVszg2+whHjgnI9KOEOdFdhOix9687Q+rNQ
	EU1cR0JFg5kJFthS07E6NAST5t8slkCWELj+i1pHlJrnr2QGTnaQep0e2d5qMHUIGY/AcGrg0HH
	gpd7fJeRXOBD1yWVptj34EVpb5wCHSeepImK7kKwymGO7h1Gu9NnQHkNC8K8KA1SngxGoKDP4cw
	MWBvKGDzIPB6ardPg=
X-Received: by 2002:a05:6402:2489:b0:6ba:12e2:46f2 with SMTP id
 4fb4d7f45d1cf-6cb339213aamr1276558a12.8.1797514235263; Thu, 17 Dec 2026
 05:30:35 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org> <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
 <ayPKWRLsooCE3HGs@zlang-mailbox>
In-Reply-To: <ayPKWRLsooCE3HGs@zlang-mailbox>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 14:30:23 +0100
X-Gm-Features: Aa3M54oyXVZga5Q65Jy79gw7OkY64_kKBsAXNU0ZjtFr2qukCFfWJUW0cvSRG2Q
Message-ID: <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Amir Goldstein <amir73il@gmail.com>, fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Cc: Theodore Tso <tytso@mit.edu>, Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:04=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> > On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> =
wrote:
> > >
> > > fstests currently supports managing an underlying base fs only for
> > > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > > FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> > > mechanism into a generic upper/base fs architecture and uses it to
> > > add managed nfs support ('check --fs nfs').
> >
> > Zorro,
> >
> > I like this very much.
> > The generalization is so much nicer than all the scattered if overlay
> > conditions.
> >
> > I won't really be able to review the patches one by one, but I skimmed
> > over the diffs of each patch set and they look very nice.
> >
> > I also ran a quick overlay run and found no regressions compared
> > to the baseline, so feel free to add Test-by and/or Acked-by for the
> > overlayfs parts.
>
> Hi Amir,
>
> Thanks a lot! Generalizing the base fstype is something I've been wanting=
 to
> do for a while. Initially, I planned to fully abstract out the base fstyp=
e
> layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, complet=
ely
> symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I real=
ized
> that approach was overly complex, had too wide of a blast radius, and wou=
ld
> break a lot of existing usage.
>
> So for now, I'm trying to preserve existing behavior as much as possible =
and
> keep the changes manageable, and we can revisit further refactoring later=
.
> Since overlay is the most affected by this change (followed by tmpfs), ge=
tting
> your confirmation is a huge help.
>
> I'll wait a bit to see if there are any review points from the NFS side o=
r
> others, and if not, I'll look into merging this into mainline with your
> "Acked-by".
>

One thing to note about the blast radius.

This change also affects test runners which are built around fstest,
such as Ted's fstests-bld.

I had to apply this minor patch below to fix it.

I imagine other test runners such as kdevops might need minor adjustments,
but this is worth it.

FWIW, both fstests-bld and kdevops already have their own support
for testing with local nfs server and AFAIK the nfsd maintainers are using
kdevops for CI nowadays.

Thanks,
Amir.

commit 0a2d0d6045949399aa39739df9893f126ed9370e
Author: Amir Goldstein <amir73il@gmail.com>
Date:   Wed Dec 16 19:03:47 2026 +0100

    test-appliance: export BASE_FSTYP for overlay

    fstests is generalizing the overlay base fs config into a generic
    upper/base fs model and renames OVL_BASE_* to BASE_*, without
    transitional aliases. Such fstests ignores OVL_BASE_FSTYP and only
    finds the base fs type by probing TEST_DEV with blkid.

    Export BASE_FSTYP as well, so the base fs type stays explicit with
    the new fstests. Keep exporting OVL_BASE_FSTYP for older fstests,
    which never read a plain BASE_FSTYP.

diff --git a/test-appliance/files/root/fs/overlay/config
b/test-appliance/files/root/fs/overlay/config
index f252a70..422f78e 100644
--- a/test-appliance/files/root/fs/overlay/config
+++ b/test-appliance/files/root/fs/overlay/config
@@ -100,6 +100,7 @@ function setup_mount_opts()
     fi
     export OVERLAY=3Dtrue
     export OVL_BASE_FSTYP=3D$BASE_FSTYPE
+    export BASE_FSTYP=3D$BASE_FSTYPE
 }

 function get_mkfs_opts()
@@ -136,4 +137,5 @@ function reset_vars()
     unset OVL_BASE_SCRATCH_MNT
     unset OVL_BASE_TEST_DEV
     unset OVL_BASE_TEST_DIR
+    unset BASE_FSTYP
 }
