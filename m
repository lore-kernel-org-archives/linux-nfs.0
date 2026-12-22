Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970988;
	b=sN0cxjgtSkfGxLFWDVwNyq1sH0r8NVmxWCvOPr0BgFx7BN0Cf+dLTT8Ryv5tuZyjodkd
	 U1hmgBv6VEVh3gWO6ChPRm6QQX8d62NpqmvBwit9/Bnrojw4oAy0q5Kd+Qb5AyltqphUh
	 7P4g7tlObPJ2rWfhz7mFNlnTUEQG8bHYuGjP3K84jM31KXTbZ0IbhVRYOgr3Zpu7eGx+5
	 Br5HQeqpaAzjAwpun9LzvY1KPOvNdZCXkSvrB2MOw6SDj27YtREsAjBDN7kFH8tO0kck0
	 GZwXFv4ieMVBPgyCI5IpKK8a3j7AdsmAl1oUHqKlTqi+9/gqGz6fcmxGA2QenhbI2aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=egJO+HCZL8gePi7fe7n+uZb2eSPhKa1gnRLS21BS2eI=;
	b=jYrZj+UCnZZuMwbQdtfXHEHvUaJ1wMpwHNkZcxngwJhWzszwKPxeOc8CYlRwcx5D3ist
	 EUgPyB8CIUULp+vK8bUJqM7HmZuRs3J8ODagrgPfGafC3YSy9Hw5T05odmaegha01aZo+
	 PirOMnmaLTBdinej/N5Grty41ORPoa/54Bz91CebS+mut9S98fmlgLzzvRN8YmKjM00oB
	 Z7UwqUiKNG4d6n5xSCdpLKST7i0oAAn+/A0MzaQLgrJhlKVemRqZwJbNve1MwQO632YcS
	 NIbQsJWJqoChiEBzKUX0BT5JWGSjOY2QnTY1rAS8UrAl2877/twwSBGW6wKQI5+UNjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Da/o8zhB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F795606A334
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 20:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F795606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da/o8zhB
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681f81f3580so1073730d50.1
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 12:23:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970987; cv=none;
        d=google.com; s=arc-20260327;
        b=hU7CFDEsTZjdoqeOLCXlzDgy+FSgmMMpYtTMKVNLm+Zmd8K/fJnxNV1lrsqWbE2oR6
         UNn12HpYrEpLdIa7iFOF/gmi3nlzAg6l85BrQeqPZZaV1coR1zjFPU9z9LA5UdmVUJEF
         nMRYBqVk7D685/LrdpjMX3Dr85/3b0YFGUiontd39+LOWLr3qbnCy315H5NC9y/IoNGw
         Ok6ntece7uZVj51ZnoXkllCGWvVa8vhF1LyL662oz68aMkvIH63fxO06Y4+XyFtoN+Kw
         4bUAGoOlGEeZsaalNl+sQUVG8+wdwawFunjpU+W95RkgbaCDWFDAUbvO84kXd0asLErh
         PGUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=egJO+HCZL8gePi7fe7n+uZb2eSPhKa1gnRLS21BS2eI=;
        fh=jqSmkS5cP143Prag7qhCmPA2nCM0+Pxm4Bmmnasumm4=;
        b=DZyIt0QYEVaeAAZF99TsFwyraX17vqI0w0+WTOxO+81oeI7QSMppn1r/PB8Igswl6T
         4c9kvJTinDV4XXHiJvZt0DxqHKVi2Ytk/ThcaAn9RbCeiAjhAJkgIW+0B3v/EwHU+epZ
         aFhBXZySHFCUmdxEXQymY4bBjPXTKQiJtaBzWrt3dvJdV03xaExNhFev7kiP/CwkyGbV
         v+CCADvBZV7JbJPrySVnSYy5rLFjnnWOtoIFqD8Og19JBXpaUX4c6PRQb13uwUTjKacf
         nU0i2/RBnBUcUa7Y07MB8XyGqcA1dg1H1zieTwy7sfV5wiST1a8sFJKJvIzKACPkf0Hu
         ZYJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970987; x=1798575787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=egJO+HCZL8gePi7fe7n+uZb2eSPhKa1gnRLS21BS2eI=;
        b=Da/o8zhBsUhJYEExVkgD3vtXXPmj3TDwFChoktdlDs/E0Oqet51O8TTgqj0dluwF3v
         5ku63QXleRF1Y7LCrPeNa571uvUrVRpKIeylEC9Qq/3ZWzAyRhe//+g5EhtE/3yhkgZj
         HBCahUPCW5fBBK2pekpi+r2o4x6uXWNzl7Mt3TKZcyz/fk+WEkf90dSuBLnlIredNoh7
         DTIzRaI8w7U8hkpxjJJTqVdeUnsv8EgZAJ7zLNiWtZNV6l/LkW7jgAiFu3UvheyrUpyE
         276FwaMQPJm/Y6jAumNP0B6Rb4H2qfvVonzBgR685rJdUFRMQpddf6uqAo+QoN066s0V
         k5pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970987; x=1798575787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egJO+HCZL8gePi7fe7n+uZb2eSPhKa1gnRLS21BS2eI=;
        b=0CU6bERjVgz0mid7ITizvW1n+ZCpK4qAGde96/Q1pdjXTFUb8Q+kHW2QIKS2VfgcBf
         IoAYRyEoH+8pm2eD0qjHGKXqyRj4LbFOAx092MrpEmAG7AbbDX4FmZ2QsC8VYf2c3ioj
         YdThxQh0SRYCymeXrywriwDpVkcP92fvGLCz0TK/v9YLSm3cA3SNN4TLq7BlzZKfrd7Z
         TgyiXfwVAwXTr3NcH3aUa2SuAHeHrpXjgiHDsu2DfMK6qMjil0DtQ87hcOYXfc50Hs2E
         aPVdMoxpFqqXv4u0FV8hlFdxwCmsImISI/n842oWTU82Lz0pVWx7/Qu66HoyYYWn35bg
         OLTA==
X-Forwarded-Encrypted: i=1; AL+hErE+1Pyi5szw4WJVGWsYKLQtxMEzyhS8KeAYPBknN0dcX9QtvvOKTmKf+yLqu4a+9t+089qdf9cTo0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uET7LRshhuyx8z39SfPA853wsYnWU1rGApdoFeLKys1y6IeQ0J4
	Ukccywa+kYCPG8kvnuI7GcZWZusdX8YEtMRS8syc791LImAAkQQZW2/zWtnwiY0XD0o8D7s+SvH
	s6YOC52r5iai0E+JsGhSjPiMGApPtWDA=
X-Gm-Gg: AZFdTZdtGp11MaZBXDap0Mr4++7Iu/ne+g+r0rxurhGgNwMVQjpE2XjX9NBZFBf8Pvr
	g32MFyAQb3Xvy2aFI/FGPwxNo6U5YRdK4viKzJa2Dd+B6T+irN6ATLD8HsMdvtQiI5YrfulAONl
	sASKztPucHUCn0wIrUbknrpPiodalat6dAPFwsH9t+iDdm1DLNw2mjC/LCtjgzQJveSYVT/5gWP
	EoQBQfS3hhJjEmsoukq5RmmOJ1zXgxJxYkcd9u6IzpLO/FJ7/AOfhdaUNuTdgXhRwg78RUwzDjL
	0YDT7ksPPWx2k39civt/RFxVybDZkivxt5nD+/QQ57+zE36cUNks8O8EWf1fNVbGy/IbnYJUGri
	cwjHrMUdn62FYh1sobXfSgLa7gJ6baqofNtemswk2/U44gQSkTkE7J1H4m5ti4HWR0iVQ+PR+AX
	e9KHonjsnCdNXg
X-Received: by 2002:a05:690e:1c1d:b0:679:941a:5b74 with SMTP id
 956f58d0204a3-6820e991e1emr1216495d50.9.1797970986701; Tue, 22 Dec 2026
 12:23:06 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANkg2rNRVyYLYLaVnCz75nYvC0DAKrphNazX1Asacf8MuBnxAg@mail.gmail.com>
 <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com> <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
 <CANkg2rMdsNvRnccvEQLAcMw6udvLOggpumNWXdL4MSRKwn4xTQ@mail.gmail.com>
 <CANkg2rO8NOJmUph8AGc81_HhY8p=awDm=9iNPbJ8f_AfuDsj1A@mail.gmail.com>
 <CANkg2rOxaRAr+mfH3hP79pj-0NrGDkbZEf7B=CaXc12qvi+7Ag@mail.gmail.com> <26c6d72f-d5a3-43df-abda-8aa5a9ff5f4b@app.fastmail.com>
In-Reply-To: <26c6d72f-d5a3-43df-abda-8aa5a9ff5f4b@app.fastmail.com>
From: Rida Shamasneh <ridahani@gmail.com>
Date: Tue, 22 Dec 2026 22:22:49 +0200
X-Gm-Features: Aa3M54oU0dTx9yIxlR9tvVY4zHFkUXdKVOHYhz16yKnc4JHiddic4xRGaXo4ozM
Message-ID: <CANkg2rMRTCf7Rn0-TD5Dqe0pu4o_0oqafOKd-FUiC3V3q-TfEw@mail.gmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
To: Chuck Lever <cel@kernel.org>
Cc: Calum Mackay <calum.mackay@cdmnet.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I noticed that pynfs-0.6 was released today. Would this be a good time
to start discussing merging the RDMA support?

On Sun, Dec 6, 2026 at 3:15=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Sat, Dec 5, 2026, at 5:43 PM, Rida Shamasneh wrote:
> > Hi Chuck,
> >
> > A short update on the RDMA work for pynfs:
> >
> > You can get a quick overview from the following PR:
> > https://github.com/RidaShamasneh/pynfs/pull/1
> >
> > WHERE IT STANDS
> > I plan to share it as a series of 6 patches:
> >  1. rpc: add an RPC-over-RDMA client transport
> >     (rpc/rdma.py and rpc/rdma_verbs.py)
> >  2. rpc: pass transport hints through send_call and add connect_rdma
> >  3. nfs4.1: add --rdma to testserver.py to run the tests over RDMA
> >  4. nfs4.1: add unit tests of the RDMA transport
> >  5. nfs4.1: add server tests for NFS over RDMA
> >  6. nfs4.1: document running the tests over RDMA
> >
> > Over TCP nothing changes. RDMA is only used with --rdma, and the
> > librdmacm and libibverbs libraries are loaded through ctypes when the
> > first RDMA connection is made, so there is no new Python dependency.
> >
> > TESTING
> > Against Linux nfsd 5.15 over soft-RoCE and soft-iWARP, and also against
> > NFS-GaneshaV15.13 (source with RDMA support) the testserver.py --rdma
> > run with --minorversion=3D1 or --minorversion=3D2
> >
> > LIMITATIONS
> > Client side only, NFSv4.1/4.2 only, no reconnect, and tested only
> > against nfsd over soft-RoCE/iWARP (No real hardware or RPCSEC_GSS).
> > Some behaviour is nfsd-specific and described in nfs4.1/README.
> > I also have a branch that adds --rdma to the NFSv4.0 tests; I would
> > send that after this series.
> >
> > When do you think I should submit this patch series?
>
> I expect a fresh pynfs release might appear the first half of January.
> When you see the new release, we can start working on merging this.
>
>
> --
> Chuck Lever



--=20
--=20
Thanks,
Rida Shamasneh
