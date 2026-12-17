Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509096;
	b=OmoxdukgWHhapebdmRze3stvpmVbdLvsg25PNw2lBaYcqMTU5ujiZgior8Pk6+h2vCV2
	 T+07gMEqxZf1ntJ7cXV1aJvq0VJS+Fp02RoD0sWjmfbZKJhti/vxFU4rq6cmg0bnJqu9P
	 REzFrjdR9+V9Fnytt4ChDIGaM3CxChhG0QLU2eVhrc+aGUbzVK+iuXOAXNmKRtnTPBREG
	 SWGjvy452H+nBwqOQTjBm4gyWH6gvVzsfUIQpQ2m7n8tJjEQ9kpZflfO/FwXrP/xr+Uc4
	 LM6rLjLGaGDGb8Y2OIXhV9YwUA1P3R9s3YqGSQRVOFkXAfINdRR2kWfarsY1OpEjW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509096;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=As4IU9M7nYxfsXuJz3D5JgAtG9q7VBXmdf+IvyahRZM=;
	b=Wsv7vGIil6JQgUl4JpAw4vcRxcHVCs3AF3PnAiSK46Vlb6BQYIcNPW2P2TQ24zJT7b+N
	 OQjhkxfEXTl1MRb2Dm2EbGU0HK7/I4qllBShjekmla9Q9KTJnVX+mBICEUG8ieU3KrJRk
	 7OEIikTm/lo5CU9AFlDiN7Rdw7uGfGd2/dCkCCxOM3F3b1bKgpecfqCyE1459u4DsrTuT
	 JFz+jxl5vlYzWzwBWLd1W5LQnVyn4FBVYJxSQss07GkUjcHfwVs2bwJFWczmTaF2gT4wh
	 LStLbrzeWy/iKqIfTOSvXkTDJc+JjIv8JQwar/6HbKfIgPN+aEdTk6CkT+LVf6hiBjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLuYfqba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39869606A31D;
	Thu, 17 Dec 2026 12:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLuYfqba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551311F0156C;
	Thu, 17 Dec 2026 12:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509095;
	bh=As4IU9M7nYxfsXuJz3D5JgAtG9q7VBXmdf+IvyahRZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kLuYfqbaZyLlRJElvaCxODcyA2E8pgLf50MostZGotTRYJOSDtyogpTaeWsWbl8fR
	 0KYF5THJKYX9Mj0j5LJkaoZD3UGS2rL7Ngjj56qeMR5VL9RJ9hobmy9r8GjG9LSFFk
	 dxqv4DDrzIO2cEqI6RywADmeDg/VEyGz3+DXbX0nOCdrT78YI0Mxsi8mQxOq9lz9rB
	 F4NTSIrAoVjYr2E25UFtxWJ4BpiCS7gGFiNx44KOIhUUl6TsxPQK39pylYGbKjard8
	 YrlKbAj3ksahrWjDj2B1ijg1Uky5BP44fhZse5tKVuYv85NuNGRij/B2RE2rO5iLo5
	 aeUAkLdzAP+tg==
Date: Thu, 17 Dec 2026 20:04:51 +0800
From: Zorro Lang <zlang@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
Message-ID: <ayPKWRLsooCE3HGs@zlang-mailbox>
Mail-Followup-To: Amir Goldstein <amir73il@gmail.com>, 
	fstests@vger.kernel.org, linux-nfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
References: <20261214052929.3854084-0-zlang@kernel.org>
 <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> On Sun, Dec 13, 2026 at 10:29 PM Zorro Lang <zlang@kernel.org> wrote:
> >
> > fstests currently supports managing an underlying base fs only for
> > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > FSTYP=overlay checks.  This patchset upgrades that overlayfs-only
> > mechanism into a generic upper/base fs architecture and uses it to
> > add managed nfs support ('check --fs nfs').
> 
> Zorro,
> 
> I like this very much.
> The generalization is so much nicer than all the scattered if overlay
> conditions.
> 
> I won't really be able to review the patches one by one, but I skimmed
> over the diffs of each patch set and they look very nice.
> 
> I also ran a quick overlay run and found no regressions compared
> to the baseline, so feel free to add Test-by and/or Acked-by for the
> overlayfs parts.

Hi Amir,

Thanks a lot! Generalizing the base fstype is something I've been wanting to
do for a while. Initially, I planned to fully abstract out the base fstype
layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, completely
symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I realized
that approach was overly complex, had too wide of a blast radius, and would
break a lot of existing usage.

So for now, I'm trying to preserve existing behavior as much as possible and
keep the changes manageable, and we can revisit further refactoring later.
Since overlay is the most affected by this change (followed by tmpfs), getting
your confirmation is a huge help.

I'll wait a bit to see if there are any review points from the NFS side or
others, and if not, I'll look into merging this into mainline with your
"Acked-by".

Thanks,
Zorro

> 
> 
> >
> > The work is split into three series:
> >
> > - Part 1 (patches 1-8): Generalize the base fs config model.
> >   Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
> >   state machine (none/legacy/modern), and replace overlayfs-specific
> 
> nit:
> 
> #   upper fs     local fs       modern    fstests manages the base fs,
> 
> _is_base_fs_managed()
> {
>        [ "$(_base_fs_mode)" == "modern" ]
> }
> 
> Why not call it "managed" mode?
> 
> Up to you.
> 
> Thanks,
> Amir.
