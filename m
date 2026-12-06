Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518073;
	b=4gM+TcrPZyLukYWW3lkF/UcFSEB5vuxqVkNBKJ0NDin+YtmZvoBUz3UwLlNVvACkbdZ6
	 ws3dcvtaaDJyrfPlAbAOnSdJXp62vqaMnrlwHynlwiSpTVlAFjsnP2iMahDn27Bfj3ca5
	 NY63CZod5d81aGar5iYQz6dEE86ZUm3+eHeqaMC40cvJ57mfclCoUVoIkykUGjKQMyZRb
	 C1uTGsx+hqukBRQL1r367bmltHEsUFvtWwDKHOPepkIZtmOjyc8gzAy60Q9Fqwe7G/cSW
	 gXRvkHSGwhCxQGw7g3vWUmUVcNdbV0EFtKVfLk1v8rEGOYkcpyLufw0G/uuyf1wTttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=V9uC5clDR2cIOUqMAcr4OO+2sbkan/fcJaSdtBgtSJk=;
	b=3rjhNG6u6vOPFs5UEtgaAdMyNpaEosxMCRQQhhusV3l5n+g7LGDwohnwfHsOW2Gczp3n
	 1+6JsLXlMzDb9nfokj9xxXnpOYXt/IupqvVsJ2zzbJi/muUbduEJ5O75jtvHHgTEgRdQR
	 fuAIVEbcqEGyF4TghKqne5xQe9ZWxfgyWj9033vIK6ayG1rCpiOExnCQpx7baD0CpfwnZ
	 31L1Ngb7VZr6rT5TDlxIk8qkNI3nY+nS4TE3qnXo8ZyU+QvjOIRM8tHqw14tBL/xEBl9Z
	 pj4gnGFvF4mOyAC55e1GQf/dOl0nFbDdrxco8zwDjdlt13VPkfQkPX4uP+g1exlIv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBf1CZiD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B32606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 00:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBf1CZiD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so692772eec.1
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 16:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518072; x=1797122872; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V9uC5clDR2cIOUqMAcr4OO+2sbkan/fcJaSdtBgtSJk=;
        b=EBf1CZiDEdpECfsQ9Knia+V0MCXK+GVtPhyaBOb9ZejT7aIyY62O5OhVWQ3KHb3r6L
         ESNuqToTkkt7lHX0X9rprQqgAzcu7+9skO3Hs0LoyZbFyGOCOi6xkaqkTmdoEz0z9kH3
         FrerBuDCHs3RCkTZkFuaq2EswdNGKGpdxL+jxurRp0y+8UKaYNshy1sJrkcXv4C8pinP
         M3QuY8lmsdbRT471oPj6CgsNsuMdu4bm/WbOJcF7iJbw5LFW7CA7LpeWPVn2I9JT8RG/
         9Qvv0QY6nBl6yzyrrUFCbQJ125Y+n1yS8ilFHB8uQtTN35eELZRJFeNIv/mXjkyojkMx
         8xIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518072; x=1797122872;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9uC5clDR2cIOUqMAcr4OO+2sbkan/fcJaSdtBgtSJk=;
        b=CC1tUWJzcu9xM4Ch7yVTNrtPQn01hqgCXzu4nDhwbcbYXjnmC6ZKqiB4KyVVwXNQem
         4T6Dm8aXcfyWoB2bJArTGwjAZrQnTM3c5hGvq8PfSA/emaKzG0axENYGYjmU7vgZ+7H+
         M8Ndbt9B8QTar/u8Q+14dYklKa80B5E+U+nwX6XJgFLYoWPVD/SjBGj9FYcsQz2hb9x3
         6hhhdepA5g+P8iUAQMM1med7mP8g0KoYMUQdBgz49Gmzgbd/WG/aQowjDUItojcnEanu
         Y5FPEpIFlXXyzpqHAA5HG+eyLbs7Yh85QwijRpBp0bZbU0ISo6cKY79J0M011t5APofP
         y6ZA==
X-Forwarded-Encrypted: i=1; AL+hErGeNZJTFdJNRtMnDd6vUN7Mt3brPmmbsLcSuMsYnfdv2B6BXa1LRuulP1f2S/InQF6A7yiAdLvbWsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8O1qCm1GU9MpJJfonug5Q2htsX0DYW0gXq5g0CP26SdAiQSqH
	EpX8jbTcoe9u9lxCbBTsCMeHAqjrnCW5TAfqAb2xee6101WMp5b951tRH/95diV7
X-Gm-Gg: AZFdTZdWzgtW0mdmQRgo0uocywwtb5hu+Y3HhXhkapFyGOg9o/1qUILmAF8uD5Tmspg
	p00kI8Ar5CSijIKFr6rISJjPAFKtSagv6UlwYIGnyUrFkj/hspKrVy6YiBOXYXJvbouXrqp2/Sp
	ZOcQZMqLCuLrDEHMxfZyO0O2t57iOTEvGk6I7q80iAkvPjhQUm7aqjr2zsHyphICWuQu/45i9Tk
	CtZ3NECaVjd1CR9YbjobuxqFdX3CYE9CyBugrjZuCyt2Pralxp1WGFaaHtKIFyXe0aQcCRIPliH
	50lhWYjPcanIYiwfB6uBfjcCY+midVgIzuFbckF4B7UK71lySAWGe3L6O7VIyORTNpblMjEXXON
	x9x6Zq6vvT9aoeovAy82u9KNdjny3wg08OmF2CplYz4S8mgDzhU0ZTA1kXxIX8MybtpuE15kmOu
	lNWjnHxmQxMZ3BR709bbAZIip/6ENH98FRIQR8Ipgy0guTi6P9wwXqjSYQFiwa1cxYGtncCxH0e
	JOitt/dkFlUOYq4aSkqH/b6BALwQCOSgUuJhWQefyj2/WpnNhC9FO27dnHOzpBQ+BgnCOSc2Ume
	gNtkxTtQXpF9vyjU+pDo6cByVuii4XRsSPxokDwWrXnDnim9yAL1bHREZET/dhMgou2QKnzIeSN
	Vc9ljYA6HxCsRFZp33+Kdd4/OW8NnOeLhWon6Pf37Y0Lp7hOmgveDbfpyJg==
X-Received: by 2002:a05:693c:69d8:b0:387:2fe5:907b with SMTP id 5a478bee46e88-387521b2a7dmr6681383eec.21.1796518071369;
        Sat, 05 Dec 2026 16:47:51 -0800 (PST)
Received: from smtpclient.apple (2400-ec40-1112-5b00-8039-d134-9aef-c7eb.ip6.pentanet.network. [2400:ec40:1112:5b00:8039:d134:9aef:c7eb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm28244045eec.21.2026.12.05.16.47.49
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:47:51 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60\))
Subject: Re: [PATCH] pynfs: retry the conflicting GETATTR after CB_GETATTR on
 NFS4ERR_DELAY
From: Evan Champion <evan.champion31@gmail.com>
In-Reply-To: <ca62fae6e66f56957332f69dfc784a5230cae7b4.camel@kernel.org>
Date: Sun, 6 Dec 2026 08:47:35 +0800
Cc: calum.mackay@cdmnet.org,
 cel@kernel.org,
 linux-nfs@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <601881D1-0B5A-440D-9A1E-0B3C395C857E@gmail.com>
References: <20261205050759.2295-1-evan.champion31@gmail.com>
 <ca62fae6e66f56957332f69dfc784a5230cae7b4.camel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60)

Hi Jeff,

There are no unbounded loops.  compound() retries up to max_retries =
times (default 10) with delay_time (default 1s) between tries; see =
nfs4.1/nfs4client.py:562.  compound_async() has no retry logic.

Best wishes,

Evan

> On 5 Dec 2026, at 20:13, Jeff Layton <jlayton@kernel.org> wrote:
>=20
> On Sat, 2026-12-05 at 13:07 +0800, Evan Champion wrote:
>> A server may answer the second client's GETATTR in _testCbGetattr
>> (DELEG24 and DELEG25) and in DELEG27 with NFS4ERR_DELAY while it
>> waits for the CB_GETATTR reply from the delegation holder. RFC 8881
>> Section 15.2 lists NFS4ERR_DELAY as a valid error for GETATTR, and
>> Section 15.1.1.3 says the client should wait and then send the
>> request again. These tests currently fail in this case even though
>> the server is behaving correctly.
>>=20
>> NFS-Ganesha works this way. When a GETATTR conflicts with another
>> client's write delegation, handle_deleg_getattr() in
>> src/SAL/state_deleg.c sends a CB_GETATTR and returns NFS4ERR_DELAY.
>> It returns NFS4_OK only after the CB_GETATTR reply has arrived. The
>> code in release V15.13 is at
>>=20
>> =
https://github.com/nfs-ganesha/nfs-ganesha/blob/V15.13/src/SAL/state_deleg=
.c#L1100-L1167
>>=20
>> After the CB_GETATTR has been received, send the GETATTR again, as a
>> client would. SESSION.compound() already retries on NFS4ERR_DELAY, so
>> the test does not need its own loop. If no CB_GETATTR arrives, for
>> example because the server recalls the delegation instead, the test
>> fails with "CB_GETATTR not received" without retrying.
>>=20
>> Signed-off-by: Evan Champion <evan.champion31@gmail.com>
>> ---
>> nfs4.1/server41tests/st_delegation.py | 26 +++++++++++++++++++-------
>> 1 file changed, 19 insertions(+), 7 deletions(-)
>>=20
>> diff --git a/nfs4.1/server41tests/st_delegation.py =
b/nfs4.1/server41tests/st_delegation.py
>> index bfe3f6f..86d3cd2 100644
>> --- a/nfs4.1/server41tests/st_delegation.py
>> +++ b/nfs4.1/server41tests/st_delegation.py
>> @@ -384,12 +384,18 @@ def _testCbGetattr(t, env, change=3D0, size=3D0):=

>>=20
>>     # create a new client session and do a GETATTR
>>     sess2 =3D env.c1.new_client_session(b"%s_2" % env.testname(t))
>> -    slot =3D sess2.compound_async([op.putfh(fh), =
op.getattr(1<<FATTR4_CHANGE | 1<<FATTR4_SIZE |
>> -                                                          =
1<<FATTR4_TIME_ACCESS | 1<<FATTR4_TIME_MODIFY)])
>> +    ops =3D [op.putfh(fh), op.getattr(1<<FATTR4_CHANGE | =
1<<FATTR4_SIZE |
>> +                                    1<<FATTR4_TIME_ACCESS | =
1<<FATTR4_TIME_MODIFY)]
>> +    slot =3D sess2.compound_async(ops)
>>=20
>>     # wait for the CB_GETATTR
>>     completed =3D cb.wait(2)
>>     res =3D sess2.listen(slot)
>> +    # The server may answer NFS4ERR_DELAY while it waits for the
>> +    # CB_GETATTR reply. If the callback has arrived, send the =
GETATTR
>> +    # again. compound() retries by itself if it gets NFS4ERR_DELAY =
again.
>> +    if completed and res.status =3D=3D NFS4ERR_DELAY:
>> +        res =3D sess2.compound(ops)
>>     res2 =3D sess1.compound([op.putfh(fh), =
op.delegreturn(deleg.write.stateid)])
>>     check(res2)
>>     if not completed:
>> @@ -586,17 +592,23 @@ def testCbGetattrAfterSyncWrite(t, env):
>>     cbattrs[FATTR4_SIZE] =3D size
>>=20
>>     sess2 =3D env.c1.new_client_session(b"%s_2" % env.testname(t))
>> -    slot =3D sess2.compound_async([op.putfh(fh),
>> -                                 op.getattr(1<<FATTR4_CHANGE |
>> -                                            1<<FATTR4_SIZE |
>> -                                            1<<FATTR4_TIME_ACCESS |
>> -                                            1<<FATTR4_TIME_MODIFY)])
>> +    ops =3D [op.putfh(fh),
>> +           op.getattr(1<<FATTR4_CHANGE |
>> +                      1<<FATTR4_SIZE |
>> +                      1<<FATTR4_TIME_ACCESS |
>> +                      1<<FATTR4_TIME_MODIFY)]
>> +    slot =3D sess2.compound_async(ops)
>>=20
>>     completed =3D cb.wait(2)
>>     if not completed:
>>         fail("CB_GETATTR not received")
>>=20
>>     res =3D sess2.listen(slot)
>> +    # The server may answer NFS4ERR_DELAY while it waits for the
>> +    # CB_GETATTR reply. Send the GETATTR again. compound() retries =
by
>> +    # itself if it gets NFS4ERR_DELAY again.
>> +    if res.status =3D=3D NFS4ERR_DELAY:
>> +        res =3D sess2.compound(ops)
>=20
> Should this if and the one above be a bounded loop? There is no
> guarantee that the server won't return NFS4ERR_DELAY more than once.
>=20
>>     check(res)
>>     attrs3 =3D res.resarray[-1].obj_attributes
>>=20
>>=20
>> base-commit: c512a976d2e3962141f7990845d921ff4f8a03f4
>=20
> --=20
> Jeff Layton <jlayton@kernel.org>

