Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630530;
	b=SET9nbadrniir3LuiERxTJYrMi/LEGhjvVAxsoN4ICicLL761MTr+t19w365xei9LUeG
	 w0Cjla5z74Jgn5K2aBm6UTbhdal3v/o/HPEFeGRQINOZEafZpyo+feuWADOTjAsRxwm9c
	 itYcJyNF7WphM2Lv7qJIPiCoGUcFRRT+fsEzx3DSmVGlXdXIBjnZM1e5mAJIPBiv/xygx
	 SY3uPdlc+E7WizLkRN6Gi6Z4HDwBJhc6Kdmc00QTFNgGYWYk6ugOhLdJ8z5voZBZyymXk
	 6gHHOFGjXb1P7mIOwUoz9OfUYBbQmhyNmjJKS7XevNjWxjkhL2kquLjEVZEwGwmiK8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=76bL1HfGjJ1URC9c7IRk/L9+PBN5ewhrAudekp1fOzU=;
	b=nxEK2hhQsYKgxfcAupLLqMfzBo4Fjp0/y6cFAiU+DlOAPwhr53hFPMMuIcPL0KzgsVui
	 rMRQHLT5P1mDyaG2WcM0ASuUyAZqjBR/1JdYNJTRU5nY2AmAi6h7JxnNJJBL9bGqLbtZV
	 33XxofmqXbGIaxI+I8hnPt5WgZoOYT+1oqnpqXJYtEo3vrP3EChFr7xO4jsmBjQ/+HLxv
	 hUn11D3Y8aQxcJcFCKiBbQwzD+cNYa0CDHxExftejG5eByIF81hmcfRpvt+1X0X0i9Fik
	 yAjj2qZwCIYkdL20wjmP1F7wd80OecS1jGe5EPT2DqffGLRnfeFvFZhEzAqMSdJhXww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJxkSCFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73B2606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJxkSCFD
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57ed36fe509so3727030b6e.3
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 03:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630528; cv=none;
        d=google.com; s=arc-20260327;
        b=eaf0azwlhp94iarO78FVqlxe+I7UU+3GWU4qoGaxrbOcHN9mavgVhmVled7nIAp6af
         iQguMoQwyib+eTJfbjs5kec+vSIUm+Z+7ndMxmPkIrDWjY93YP/9MFugbQbS/9E+ph5m
         BbXxhkoKhJRvVWSs2wRsklX7UZ0WzMePVbC5zfhccvgYSvCxIKQitxfSvbRkAZVK/LbN
         aXF4kJiiB6HSdWIB98/drXOfaBBa2Pof5/EitP7G2G49o0+ebYBm/yybaEuYSfcN4RiM
         4jt1uqgxcJDQP8Q4OnEsbU/uQLpPRmIpEW+TIQDRsoUfxTZfHYWCgVJPxcboy77XRCnV
         0FiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=76bL1HfGjJ1URC9c7IRk/L9+PBN5ewhrAudekp1fOzU=;
        fh=maPJsvo64+m/Ly8nbR9HQMEiaf+fj1pG4/UnGh1Z7zI=;
        b=CaQS7g5ZzfiwHW91qS+7d6ga8bGUUqj1xma24gtYDCRKnZQki4CXIr3ontiwPpRtkT
         WQ9bRC1vT2LBd2RzuH9zF2u5EPtyWvYO02/Z9XjeVFBD0C791ClICIS4jPRNW1kR5Vud
         ucZnGWZCWsgiDxIce2LegW5BXvtU6hq+KPx4PYyjrdUS3XP21fWjn5nF6rwr8GbQLo9H
         36n0SCb8HpTjaT36JKsTutUEHiDFzPZSx9KeRfSgKzhTh/DZ0j2EfQbmkg1pdMGV+waS
         cQroO9Cnxz+0YGzPua8qSHfLtYyzzG8KPD1+PWLzJao3eWK+Jdey4T4lk/TnXUNLCqOG
         Lb6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630528; x=1799235328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76bL1HfGjJ1URC9c7IRk/L9+PBN5ewhrAudekp1fOzU=;
        b=lJxkSCFD8Gpjcp6qxcCEJQdmMk0s5pcMu90fxfxkFZSJlxPUg5DN6KbEQt/zl7OaTE
         nv3D26lPlUaWAxOmABSUnFH6sXTGdeAsVjsDgSQgZWfjrgol6q5qp4p08P5c0J44zR2B
         9d5Ce+vg6rdmWeXDPYCD2+4gQx7vEhRKgRtrq88gRYtf5OORPTXsTz1Oly2ewMSjQKo2
         YtmH//Ar8+l62JrDwE+O5RXedLbwlVEVJhZsFqBwmaP8hGdJNrOGTQXNQ5QuoJ5gjSpI
         v4sWBheFYV1LC2SWbSijYINEM+hRVL7WruGVLSV8kdJ3rWdnwT+7KR1mcuQJ29+HzVjK
         0fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630528; x=1799235328;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76bL1HfGjJ1URC9c7IRk/L9+PBN5ewhrAudekp1fOzU=;
        b=s9ihzR8Fo5WhHvXTqac+6dCG/AkGeLSuftVj/Gj/Tj+U5JEtSMqsxP/0sTlnLEGNPU
         AYEDJ+jDM08Uj4/Xh84t0+1T1Zq+3xP01MXYrtLu71svDvv5I/Puk7cp8gVJxFzwlZCP
         KrUp0prM75cGBoVwyhXEB9NJ2usZFEfTz4KHC+aGUMd6CAQvKsGSwUcCQ3rFTtT8lSWj
         W+dEfvRyIy4RgS8wwgBi+HSQplSO4zjoT/Ts8BY9L+i7RFElXJqjXIPnmsUE49X+FjkB
         VbTvHCMTlZJQTZTuIwaLqXC5dzGhOzkqzargcvzqHweIEZAOFL7HtyaEwz0vpxNvWMRl
         nYNQ==
X-Forwarded-Encrypted: i=1; AL+hErGSQoWKfyc5upTiLt+7ckBoh6+zBe5iPMKm74lnMW8evQDQTqlBu989OraNISWmQT6UXH8RtxBBrS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4JxNydvWflEZRjS1RzdvKUHBqzxmBDMhXQofQCOzfMnqDrcME
	lOZA7LbqckH6S48XGX0jSpq4ZQXqCiQRdrxotOzjkSh9fRBfG/NR6rVaIbXunjCGyXkkRomiOdg
	D885WKF2GTYFubCdupqxims9Mu4I1rLY=
X-Gm-Gg: AZFdTZcr+9Es5TwcWDnYfTvjBcVjAqavc2wtZFO0Gr+IO+hgRStWP6u6FvdW8zBHUGP
	xiBO8I0TKWrGXQ34D7L1tPktGR+Nnl3psYCGxB7EtwK/1pWWiWVdX0WjbgpafA9uHy0T6ctsYKp
	j2VwliKo10+VMD90CMH/3vr5U1G780PuCBTKUrt8qhDsiysMN+ND5hKS/b7VCTj7Kaek9oCbH7k
	sHI9zOi8fbuxrtV6AVZyr0GOETpUO6WgXbNQpyh2kOzZ6CoHmSxi0FGdS2aGffMsFXx2NlWu141
	2soaQZtyxwVQcGLSz1u4sjd0RZyO3oR+NCpgPaCD+JQmah53R+QpeQSx4Sa/rYR3lwIkwfC6V+n
	H1Rd/XeU97PoEteEaVavpHNl69LwbLcZ5DLpBBRwEPU9unNhgyKPf5TeUUtg=
X-Received: by 2002:a05:6808:4f08:b0:588:e381:5485 with SMTP id
 5614622812f47-5899dcc8e23mr22209509b6e.27.1798630528548; Wed, 30 Dec 2026
 03:35:28 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228143238.2810738-1-zlang@kernel.org> <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
 <CADVQ27q1sderwa8pqb2_u6C8DPeSq=aw4rBKSFNzL+Ug97hf-w@mail.gmail.com>
 <CALXu0Udh9XvX2=hA0dnZMAeGVLt7LyegdRmdeDfgZpjS=5GC+g@mail.gmail.com> <azTnbrx0bxea3Mqv@zlang-mailbox>
In-Reply-To: <azTnbrx0bxea3Mqv@zlang-mailbox>
From: Cedric Blancher <cedric.blancher@gmail.com>
Date: Wed, 30 Dec 2026 12:34:50 +0100
X-Gm-Features: Aa3M54oBFhLvq4y_5yLTIqocwb3GQDCi0eBrz02OaFVT4n1RYL6gUfSZzs6H6TE
Message-ID: <CALXu0Ud9qnZio1-_M-AWpLZA2J19+kC7DbR13xZUpeydeb2XRw@mail.gmail.com>
Subject: Re: Linux NFSv4.1 client, only one backchannel? Re: [pynfs RFC PATCH]
 server41tests: test CREATE_SESSION forechannel slot minimums
To: Cedric Blancher <cedric.blancher@gmail.com>, Zorro Lang <zorro.lang@gmail.com>, 
	calum.mackay@cdmnet.org, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 at 12:17, Zorro Lang <zlang@kernel.org> wrote:
>
> On Wed, Dec 30, 2026 at 09:02:00AM +0100, Cedric Blancher wrote:
> > On Tue, 29 Dec 2026 at 19:38, Zorro Lang <zorro.lang@gmail.com> wrote:
> > >
> > > On Tue, Dec 29, 2026 at 6:47=E2=80=AFPM Cedric Blancher
> > > <cedric.blancher@gmail.com> wrote:
> > > >
> > > > On Mon, 28 Dec 2026 at 15:32, Zorro Lang <zlang@kernel.org> wrote:
> > > > >
> > > > > Add min_slots-gated tests for servers enforcing a minimum forecha=
nnel
> > > > > slot count, plus a backchannel case in the create_session all gro=
up.
> > > > >
> > > > > Per RFC 8881 Section 18.36.3 a server may change the forechannel
> > > > > ca_maxrequests value in either direction, so a server enforcing a
> > > > > minimum raises a request for zero or one slot to at least two ins=
tead
> > > > > of rejecting it:
> > > > >
> > > > >  * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >=3D 2
> > > > >    (min_slots flag).
> > > > >  * CSESS31 (one slot): NFS4_OK with ca_maxrequests >=3D 2
> > > > >    (min_slots flag).
> > > > >  * CSESS32 (two slots): NFS4_OK with ca_maxrequests =3D=3D 2, gua=
rding
> > > > >    against a server that ignores ca_maxrequests entirely
> > > > >    (min_slots flag).
> > > > >  * CSESS33 (one backchannel slot): NFS4_OK with
> > > > >    CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
> > > > >    ca_maxrequests =3D=3D 1 (create_session all flag); Linux clien=
ts
> > > > >    request one backchannel slot by default, so a server must not
> > > > >    over-restrict the backchannel.
> > > >
> > > > Why do Linux clients only request one backchannel? I thought the Li=
nux
> > > > client supports more than one backchannel?
> > >
> > > Hi Ced,
> > >
> > > Sorry if my wording was ambiguous, I meant one backchannel *slot*
> > > (ca_maxrequests =3D=3D 1 on the session's backchannel), not a single
> > > backchannel.
> >
> > Thanks for clarifying it.
> >
> > However this leads to the question:
> > Does the Linux client not support multiple backchannel slots? Or is
> > only the Linux server capable of supporting multiple backchannel
> > slots?
>
> Hi Ced,
>
> Good catch, I just double checked the kernel code and my commit message
> was inaccurate.
>
> Both the Linux client and server support multiple backchannel slots.
> On the client, CREATE_SESSION uses the max_session_cb_slots module
> parameter (default NFS4_DEF_CB_SLOT_TABLE_SIZE =3D 16, capped by
> rpc_num_bc_slots()), rather than hardcoding 1.
> On the server, nfsd tracks backchannel slots via se_cb_slot_avail
> up to NFSD_BC_SLOT_TABLE_SIZE (32), clamped to what the client
> requested.
>
> A client can still legitimately request a single backchannel slot
> (e.g. with max_session_cb_slots=3D1 on Linux, or other RFC 8881
> clients), so CSESS33 is still useful to ensure a server enforcing a
> two-slot forechannel minimum does not over-restrict the backchannel.
> If you feel that's right, I'll fix that wording in the commit message
> for v2, e.g.
>
> change:
>   "Linux clients request one backchannel slot by default, so a server
>   must not over-restrict the backchannel."
> to
>   "RFC 8881 permits a single backchannel slot (e.g. a Linux client with
>   max_session_cb_slots=3D1), so a server enforcing a forechannel minimum
>   must not over-restrict the backchannel."
>
> Please feel free to correct me if something wrong :)

Please also mention the current Linux backchannel default
(NFS4_DEF_CB_SLOT_TABLE_SIZE =3D 16).

Ced
--=20
Cedric Blancher <cedric.blancher@gmail.com>
[https://plus.google.com/u/0/+CedricBlancher/]
Institute Pasteur
