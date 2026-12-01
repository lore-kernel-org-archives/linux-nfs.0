Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154458;
	b=YK5g0Nnp+7YsSqBHJU3TFl016NUDgrDUx+5iAdVk4zJ+eHexcvyjST0wJ5YLuLCZ0s65
	 0quGLXYauZjVYlcgkJ9ZOrYUh9FPSH+iXb4VRFKYm7qqQ2jO/npmj68H0dGEvt+8zlUcs
	 tJJ+kCfTeVMthjrqenH2A9sNuH293Ilid8nyvSi5RnXYnog+gGsBkS0g0eNZOeYiaxCgV
	 6TappXvb4Ib+s8OF22n+k7hStoXTkr06V1C463R5po5azdCHBzyee9zFMNL5DolYukU8x
	 fK7uNqzwdw+bOnOV4cSu1RlJ7O7ogEkpz8Bw2bV2afZQV5FjUqylrX+lpby2vOkja+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154458;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=VDiICyCPoE2oSnAwZDCKub9FYdZaqCciBPQWhy4G8qE=;
	b=RZW0AZ2gyeByOpVVj7E/m0J8hK8aUnWtUAiPE6LVr96NJjeH4J7f14uuKZ5yYSaWOA5h
	 kmjQYR8vAmjM+uVQEHy+9LScNgcDYZ/sN382pSnqwykoqe+ciH5pDA8mz4wt9UtTeHsO5
	 u5VRq0owQJgFdqgRIKP2HgfugkJrDuK6E/z4nbjNQvwh0g3JIqdZtJJrWWPSn/bTr+Zwr
	 xoEZ534jEu0Gk2b719G/rPGT++ayVfRn6R3xwJd7N47H7rwWNGLgc+pDfCBRdZWnJTye4
	 T0CPfKyhKLmqS2R3sHPgrwKgbM3k9PPTPY74GMGeXhVoIZFzTU01dcuHnvZUuQPaCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VYlqXgPc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A677606A339
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 19:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A677606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VYlqXgPc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796154457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VDiICyCPoE2oSnAwZDCKub9FYdZaqCciBPQWhy4G8qE=;
	b=VYlqXgPcOWNwACeWj0RvPTeCwSLZrdck3Nlt8ck7cMMMo5R8n42zH9HJ2AIHv6eWddGp44
	oBPBhLYmiyo/Yso+dNoisH7+4NLZ2yZIHkbXhn+hoOAS0gKPbbWqycXbJhhqHv0Ke9ixFL
	G1LquZeK4yUBmLVs+FzaA2tr2UyJV2E=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-436-2_0GTPvoOrO9LX9YSGaoVg-1; Tue,
 1 Dec 2026 19:47:35 +0000
X-MC-Unique: 2_0GTPvoOrO9LX9YSGaoVg-1
X-Mimecast-MFC-AGG-ID: 2_0GTPvoOrO9LX9YSGaoVg_1796154454
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5E1461933F88;
	Tue,  1 Dec 2026 19:47:34 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 326C218011D8;
	Tue,  1 Dec 2026 19:47:34 +0000 (UTC)
Received: by smayhew-thinkpadp1gen4i.remote.csb (Postfix, from userid 13752)
	id 99ABA5D27D82; Tue, 01 Dec 2026 14:47:33 -0500 (EST)
Date: Tue, 1 Dec 2026 14:47:33 -0500
From: Scott Mayhew <smayhew@redhat.com>
To: =?iso-8859-1?Q?Aur=E9lien?= Couderc <aurelien.couderc2002@gmail.com>
Cc: Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Subject: Re: Which Debian version has working krb5p support in NFS server?
Message-ID: <aw8kVe9Y9VHeD_-R@smayhew-thinkpadp1gen4i.remote.csb>
References: <CA+1jF5pNXvipBz8Hh3LWn=H07JJGEJPVH_hWZYCE8GhB96kvgg@mail.gmail.com>
 <6bf939ae-c29e-475c-9261-0cddfc31805a@app.fastmail.com>
 <CA+1jF5roNowGUBSAS-v7uC2GzZTgrLzXD_h_HLVuKOsb1qMu_A@mail.gmail.com>
 <7c0d12cb-4483-4a67-a8a5-5ae75c9f1e32@app.fastmail.com>
 <CA+1jF5rXRcOV+8iY4q0YpZY3cET3C=syTX8Jd1Sq8ygu3VTfdQ@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CA+1jF5rXRcOV+8iY4q0YpZY3cET3C=syTX8Jd1Sq8ygu3VTfdQ@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Sat, 28 Nov 2026, Aur=C3=A9lien Couderc wrote:

> On Tue, Nov 24, 2026 at 3:37=E2=80=AFPM Chuck Lever <cel@kernel.org> wrot=
e:
> >
> >
> > On Tue, Nov 24, 2026, at 3:04 AM, Aur=C3=A9lien Couderc wrote:
> > > On Mon, Nov 23, 2026 at 3:28=E2=80=AFPM Chuck Lever <cel@kernel.org> =
wrote:
> > >> On Mon, Nov 23, 2026, at 5:03 AM, Aur=C3=A9lien Couderc wrote:
> > >> > Which Debian version has working krb5p support in NFS server? We t=
ried
> > >> > to start a test campaign with krb5p, but that project stalled in
> > >> > September because neither Debian 12 or Debian 13 seem to have work=
ing
> > >> > krb5p support.
> > >>
> > >> Have you reported this to Debian?
> > >
> > > Funny thing is, the Debian people suggested asking in
> > > linux-nfs@vger.kernel.org, to get a list of known "safe" kernel
> > > versions and "known" broken kernel versions.
> >
> > Nothing you've said so far indicates whether the problem is in the
> > kernel or in user space (nfs-utils, libkrb5, or a configuration
> > issue).
> >
> > krb5p is working on my Fedora systems just fine. Please pursue
> > this more aggressively with Debian to rule out a distribution-
> > specific problem. You can tell them that we aren't aware of
> > open kernel issues with krb5p.
>=20
> Let me rephrase the question into two questions:
> - Is there a list of kernel versions where krb5p works
> - Is there a list of specific kernel version ranges where krb5p is
> known to be broken?

I don't have a debian 12 vm handy, but krb5p works fine for me on
debian 13 and 14.

// trixie

root@trixie:~/cthon04# uname -r
6.12.118+deb13-amd64

// trixie client, trixie server

root@trixie:~/cthon04# mount -o v4.2,sec=3Dkrb5p trixie.smayhew.test:/expor=
t /mnt/t
root@trixie:~/cthon04# grep krb5p /proc/mounts
trixie.smayhew.test:/export /mnt/t nfs4 rw,relatime,vers=3D4.2,rsize=3D5242=
88,wsize=3D524288,namlen=3D255,hard,proto=3Dtcp,timeo=3D600,retrans=3D2,sec=
=3Dkrb5p,clientaddr=3D192.168.122.157,local_lock=3Dnone,addr=3D192.168.122.=
157 0 0
root@trixie:~/cthon04# umount /mnt/t
root@trixie:~/cthon04# ./server -a -o v4.2,sec=3Dkrb5p -p /export trixie.sm=
ayhew.test &>cthon.out
root@trixie:~/cthon04# echo $?
0

// trixie client, forky server

root@trixie:~/cthon04# mount -o v4.2,sec=3Dkrb5p forky.smayhew.test:/export=
 /mnt/t
root@trixie:~/cthon04# grep krb5p /proc/mounts
forky.smayhew.test:/export /mnt/t nfs4 rw,relatime,vers=3D4.2,rsize=3D52428=
8,wsize=3D524288,namlen=3D255,hard,proto=3Dtcp,timeo=3D600,retrans=3D2,sec=
=3Dkrb5p,clientaddr=3D192.168.122.157,local_lock=3Dnone,addr=3D192.168.122.=
114 0 0
root@trixie:~/cthon04# umount /mnt/t
root@trixie:~/cthon04# ./server -a -o v4.2,sec=3Dkrb5p -p /export forky.sma=
yhew.test &>cthon.out
root@trixie:~/cthon04# echo $?
0

// forky

root@forky:~/cthon04# uname -r
7.3.6+deb14-amd64

// forky client, forky server

root@forky:~/cthon04# mount -o v4.2,sec=3Dkrb5p forky.smayhew.test:/export =
/mnt/t
root@forky:~/cthon04# grep krb5p /proc/mounts
forky.smayhew.test:/export /mnt/t nfs4 rw,relatime,vers=3D4.2,rsize=3D52428=
8,wsize=3D524288,namlen=3D255,hard,fatal_neterrors=3Dnone,proto=3Dtcp,timeo=
=3D600,retrans=3D2,sec=3Dkrb5p,clientaddr=3D192.168.122.114,local_lock=3Dno=
ne,addr=3D192.168.122.114 0 0
root@forky:~/cthon04# umount /mnt/t
root@forky:~/cthon04# ./server -a -o v4.2,sec=3Dkrb5p -p /export forky.smay=
hew.test &>cthon.out
root@forky:~/cthon04# echo $?
0

// forky client, trixie server

root@forky:~/cthon04# mount -o v4.2,sec=3Dkrb5p trixie.smayhew.test:/export=
 /mnt/t
root@forky:~/cthon04# grep krb5p /proc/mounts
trixie.smayhew.test:/export /mnt/t nfs4 rw,relatime,vers=3D4.2,rsize=3D5242=
88,wsize=3D524288,namlen=3D255,hard,fatal_neterrors=3Dnone,proto=3Dtcp,time=
o=3D600,retrans=3D2,sec=3Dkrb5p,clientaddr=3D192.168.122.114,local_lock=3Dn=
one,addr=3D192.168.122.157 0 0
root@forky:~/cthon04# umount /mnt/t
root@forky:~/cthon04# ./server -a -o v4.2,sec=3Dkrb5p -p /export trixie.sma=
yhew.test &>cthon.out
root@forky:~/cthon04# echo $?
0

>=20
> Aur=C3=A9lien
> --=20
> Aur=C3=A9lien Couderc <aurelien.couderc2002@gmail.com>
> Big Data/Data mining expert, chess enthusiast
>=20

