Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990333;
	b=kwPjjqZJONYTRC2KLj9/usdNskr08jeshM2On2gHDa3smCaGkqgqPam+ET4GLJNPWF6h
	 avGDwGOawEUDXFi8k1m9/2SNcVczD+SZF4ULRuw4DO48VT4dH3GJagEdF2SB6TgMH+Mz7
	 VQnYJ530IfPMvE5+b84hW87aewMR4mTgVOpaZSNFE3lSwu/x5LZ/g9RYuqa8gNnfE6nd+
	 AiXgEEnxpKggTeR553nLzyENqE0nGpQRowoJxbbj84MMcJWFi/dpiOScRg0Eila+44sde
	 W+5woXDojOL3UTdZ37r472HMh4cQw+vw2PMbzGX1CpKVRFxerIsKMYBAcZEiyxaxmng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sQzh1TS1D+rBQ9wJIhjKbM1G9vRKDEnsgYB2QaQ1f8M=;
	b=k6I5peyvnv82XhxVepc1RWS+FcmQTFDm0Ec+DQ8mw+amIL4v2VbaNDmKWusQrEwWrl12
	 iHK+6a8VrGWRsT+TrRtDJRms2MAyPBr7/8e8aMqa4vtnlnYEMhpnIoHtEQi7MztfPCZEH
	 bIotITtJgF2jQ+shMWAGE7NJFCR3Dm87VYlnEVBjzxmH6vrjzwa2Mlhjd4UjOZjosktcR
	 ufXMscwlCJ2VULEU/5RtPxRoGe2yv0DlvElckn1mGDNn7Tf82x9taneMN1CNR4iWlgKeH
	 44KHh8s4kSeaOXP+VJDa022tMeZ7Z0bGN/6MvpsdAVXUpouFGwITkKHs0vmb0xu+22A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWwN25PK;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0300D606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0300D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWwN25PK
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-845788309b4so4499016a34.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990332; x=1796595132; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sQzh1TS1D+rBQ9wJIhjKbM1G9vRKDEnsgYB2QaQ1f8M=;
        b=SWwN25PKV48/QnrALyONEFxPtq0rne06ALAeCtO8aLoxHWeFPie172cezjjhiescWP
         Gfveff1TEbbD15WqGxe+37JOVXrwYKzeoc94VIvvQqjSSdIGnaV8f4CBM+Re83bKAKIe
         MPggCD7VXuDr7+Qx7Wlbv+e3sIO8vqARIaUeNP2ZodbfRNy34yko1FqGWH/MtC2yjeJF
         9YStFsBXtCUrW8nrBC88XEA5EYxwZifwQT8u5F0an1PjSIBZTnkqtU5aNXFiUoqwqYa6
         BQ4Wu3BaMNoc2Kcjn6iaINnqYFSsh+0nwipnUPWYWk9ue7hydFjk4jMFwdgacgngJy0f
         miBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990332; x=1796595132;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQzh1TS1D+rBQ9wJIhjKbM1G9vRKDEnsgYB2QaQ1f8M=;
        b=kdR0Z/wy5rHMoKgb+XW9rX9CCD8yWF8NzoA3MwUEyshW8Z6Nl7awHUGO+y9Q7+CShu
         WmlZAX6753vIxd8sBcqLDuXGPLOChg/OEob/QQHx6dSnCOm5sRFVnhcbWyCzmJRk7+ZC
         MoLpNZHcD0P5x+fzzgzOucrrrl9eZLbyltLnyeXkz9ad9839OfAti3+Nq/NJ9+x1KWik
         UZ+NbTPS9Z1tg09ShMZLTed8sINQ1BmN2WOTBeTU5rGnfVnxzPgBqE3gcMlHXAU5Z1U/
         nubC01VL6Xsu4qfXM8tUVzPYwm5BSGU3D2Z9e7gK9baTjBUskZFUTMJf9rDqeT3FO/BR
         fm6Q==
X-Forwarded-Encrypted: i=1; AL+hErHtnP2wijFFbNt4fvHDVI78F06OdUnCHRmnVe0+xFM7hT75QQK9D2mbWc2MyEgKz8v7jQ96ccV9piY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nT+aNKyUnqMSFJ/QkEwUkJDXtXoLNzUXgtk0kV250bXhFlUn0
	15QFF8lLT/kO2TpOHTKVDK9c9xB94klBljhOBEt+HBA0m+FQWrppN58=
X-Gm-Gg: AZFdTZeSon7cTM9cn4nM9kHdk63F2b2WPWBjKRRDm67vsS7GAuGgSMChVq5ZPiCiDQZ
	/1Y385O1SUjP8VxWuWmxlxF9PJU1x+oN6BrHazy+HjkLY8zRCEiIJJwzU8ippzGnPDbo7yO/M9X
	UDDgDqbBRPbHD3+hJpmbwJXHlKiX8od4f+Joq7RtCes3WB1Gl4zrbzR8hCpVl6EmFFGR4+vpXdk
	dzXhHtVldpKuoy6tfEbOv93NjqQ1edxCgtQPe3szmEUI1QfguLPGtWFaUuprBm55zSVvKzivVcg
	RjqP1Ltj3EcQB7IyUHeDNBPTkugC+OSqzMmrreDpQN1oSwH548gTJB4DWRj+/yWYqTPNulVzHIZ
	hvA84Gkwh1JAKLV2HQEMKOwP5Sllz4sEEGnG6ZwioJR5DUCGT65ybdbTWeUpxSfJvne+/vawUBf
	doOesTvxi25uVasEIXwsW0wf62Q6DKuGv77ch/RH24mlQDiSMzqPZUeENLVXuYkQg3PK5Z0p23G
	dkPuSGzvlWV5ub7VWWjnlywd7GTonffvqgqyAIsLcqep4MKbwrHRFJd0ESM2SwZVopInQCSKQHT
	IsV+4+UUdRHPKYiO4+cvBovwerrvsX27gf2hEkysshtUto/VImbjg2nrpyZTpeIJpGsZyQ5evU1
	4xVlpbrvMLq6xgrsqmSHwdJx4dUu/wBlAUIgwq8LzYqw59j5McES8fQUDP80l2f9cyb2z5ppYlJ
	QhWPdEVG0lKngs7t8rEnkFnb10RRWLCDDrmQ==
X-Received: by 2002:a05:6830:2e07:b0:862:ef64:cbe with SMTP id 46e09a7af769-86315ae393cmr45362055a34.31.1795990331875;
        Sun, 29 Nov 2026 14:12:11 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm21686684a34.10.2026.11.29.14.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:12:10 -0800 (PST)
Message-ID: <2e4acab51bd05b05f5b04e86369893c41f2921d4.camel@gmail.com>
Subject: Re: [PATCH] pNFS/flexfiles: restart a write that the DS error
 handler retries
From: Trond Myklebust <trondmy@gmail.com>
To: ben.coddington@hammerspace.com
Cc: anna@kernel.org, linux-nfs@vger.kernel.org
Date: Sun, 29 Nov 2026 17:12:08 -0500
In-Reply-To: <8ee107c9d0c68b6d0ee7305605ff7edbe0ffa160.1795108832.git.bcodding@hammerspace.com>
References:
	 <8ee107c9d0c68b6d0ee7305605ff7edbe0ffa160.1795108832.git.bcodding@hammerspace.com>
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

On Thu, 19 Nov 2026 12:25:36 -0500, Benjamin Coddington
<ben.coddington@hammerspace.com> wrote:
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 5c289737366f..41cd9254bdd5 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -1922,6 +1922,7 @@ static int ff_layout_write_done_cb(struct
rpc_task *task,
> set_bit(NFS_IOHDR_RESEND_MDS, &hdr->flags);
> return task->tk_status;
> case -EAGAIN:
> + rpc_restart_call_prepare(task);
> return -EAGAIN;

For a LOCALIO write to a v4 DS, a local -ENOMEM, -EAGAIN, -ETIMEDOUT or
-ERESTARTSYS becomes NFS4ERR_DELAY.  So this restart now sends those
writes through nfs_local_pgio_release()->nfs_local_pgio_restart(),
where before they were never restarted.  Is that path safe when
write_iter() returns the error synchronously?

nfs_local_pgio_restart() reissues the write via nfs_local_do_write(),
which runs nfs_local_call_write() inline unless nfs_local_defer_io() is
true.  The release itself runs inside the caller's
file_start_write()/file_end_write() section:

nfs_local_call_write()
  file_start_write(filp)
  write_iter() returns -ENOMEM
  nfs_local_write_iocb_done()
    nfs_local_pgio_release()
      ... ff_layout_write_done_cb()
            rpc_restart_call_prepare()
      nfs_local_pgio_restart()
        nfs_local_do_write()
          nfs_local_call_write()
            file_start_write(filp)    <- nested sb_start_write()

Could the nested sb_start_write() deadlock against a freeze that starts
between the two calls?  And since rpc_delay() is skipped for these
tasks, could a persistent error keep recursing until the stack
overflows?

nfs_local_pgio_restart() also doesn't reset hdr->res.count, and
nfs_local_pgio_done() adds to it.  Suppose an earlier iter of a
misaligned DIO write succeeds and a later one fails.  The restarted
write then ends with res.count larger than args.count, and
ff_layout_write_done_cb() computes:

 if (hdr->res.verf->committed =3D=3D NFS_FILE_SYNC ||
 hdr->res.verf->committed =3D=3D NFS_DATA_SYNC)
 end_offs =3D hdr->mds_offset + (loff_t)hdr->res.count;

Can that move plh_lwb past the end of the data that LAYOUTCOMMIT
reports?

The nested file_start_write() already happens on LOCALIO short-write
retries, and both problems already exist for v3 DS writes, whose
handler has always restarted.  This patch adds v4 DS writes to that
path.

[ ... ]

I've dropped this from my testing branch for now. The other two
flexfiles fixes are in.

On Thu, Nov 19, 2026 12:25 PM, Benjamin Coddington
<ben.coddington@hammerspace.com> wrote:
> From: Benjamin Coddington <bcodding@hammerspace.com>
>=20
> When ff_layout_async_handle_error() returns -EAGAIN for a write,
> ff_layout_write_done_cb() passes it up without restarting the call.
> The v4 handler doesn't restart it either: its out_retry path, taken
> for
> NFS4ERR_DELAY, NFS4ERR_GRACE and the session errors among others,
> only
> clears tk_status and returns -EAGAIN, after an rpc_delay() for DELAY
> and GRACE.=C2=A0 nfs_pgio_result() returns early on -EAGAIN, so the task
> exits without resending the WRITE, and nfs_write_completion() queues
> its pages for COMMIT as if they had been written.=C2=A0 They are written
> again only when that COMMIT returns a verifier that doesn't match the
> zeroed one the failed WRITE left behind.
>=20
> Restart the call on -EAGAIN, as ff_layout_read_done_cb() and
> ff_layout_commit_done_cb() do.
>=20
> Fixes: c22eeb869735 ("pnfs/flexfiles: do not mark delay-like status
> as DS failure")
> Cc: stable@vger.kernel.org # v4.5+
> Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
> ---
> =C2=A0fs/nfs/flexfilelayout/flexfilelayout.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
> b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 5c289737366f..41cd9254bdd5 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -1922,6 +1922,7 @@ static int ff_layout_write_done_cb(struct
> rpc_task *task,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set_bit(NFS_IOHDR=
_RESEND_MDS, &hdr->flags);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return task->tk_s=
tatus;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 case -EAGAIN:
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rpc_restart_call_=
prepare(task);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EAGAIN;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 case -NFS4ERR_FATAL_IOERROR:
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 task->tk_status =
=3D -EIO;
> --=20
> 2.53.0
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
