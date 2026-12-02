Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209886;
	b=HIjOLKCm5GOExV2yVGrWc3XuTsJ7mzRzOri9S+PqWiObrx7Qt557Uyemx/dw2u5SSdUe
	 vDvVcbb61yUH6PwWBhtVVp5g3LeUcvf+8La5ap5QbmGaAEr2ArozAW/wrXw8eHCiktFwy
	 NahW+A5C8tqyqdEjWBDVRkVIcF7wuQXLXiWTtSp5Wps1p/273POeIo2OBsw53oL81SGUr
	 anTSSFRq2/ogVNdIx4Qv+RczXoDTtUft2Igq9mBGJ4VrB0QEF9d+VeEbo7BUprX5NzNEk
	 j+sv+4pcPEs9CwuXS5HtYKfIzMIYcUo/FKKvbU+bxmkL2zbyHvkMyi5194rtHVOw1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209886;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=l2CDL1c65/lqXKWRRoc+Il6YrIxSWaeH3s8RNvb795c=;
	b=arGkMqQWbG+kYQ4FBMr9+bYRam9LYfLvDD05QpWFWzAUJRuqr8iuRWDLTA1fjgbNSukP
	 YaI8jxuNZd0bhqTlVMfvxjf9jXq+MdhBG2E1kbfFdbwDcKGCqsIR0u28D3meDImrmqypB
	 sgBfAW0+gplmZd0XVTSjEJP+LDHl4Sn8rQexGMMNHNxHh3OqF2olnJkrk9C/Bxlxt+4js
	 mQFdHqrVaqKuU4Q2EOkQVIpYT/iznrfwWSy3lNKD4ZyYiO086LkA2BOYNty2tzmXvvIvN
	 he2rF6FAJcc2scVs2mL6aH8mpszs363T8dyd+MeKxktJCVcXhfj4NePVwUT26DHh2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=T7ZZdcf3;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C4C606A322;
	Wed,  2 Dec 2026 11:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=T7ZZdcf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=l2CDL1c65/lqXKWRRoc+Il6YrIxSWaeH3s8RNvb795c=; b=T7ZZdcf3nVR2cOO79dOAmMhv1a
	9xf0zOkUH39TChddnqIIq9Rv16LG8cfK5ls7OosNxUm+8q+cx2i64DwEv8OizR1f3taLv88OR4NI1
	mlGrhASG5VooPibM5td/9RUMz00ut2isUONyD+SquxbVR3pBzwCLhkVoZUoCvp0Un/GtV8/G++kdz
	ZQNzxMSJXbq7wU/CW/FgLpCDrCOgzP4gz+Y0xaFzI2aMaE/aIBPyP8c0lqLiUituqLBisaT30HSIU
	4HREy01fUVbQo1O1L2pCW2dAK7rgq4PmFMd7PhyrJwFRPV4K1/LjISRxVI6uhakod9syrLaAtHzby
	QrBf9a+uFAwd+jRurSH35JYvPNwPZcqhJNMNHCsqychI/RfWAbsCi7kck9UErQ1F7JDCpdGU+fQqI
	HPn7B1i8nOQh2oyExpI2m5FxqgTxVnlDf22FJHTM6bwNsve8YgDK8xRD8Xnw6VQHYXm4Fu+cdqj80
	7UGQRqOZasou/+4jhY7GSs0M;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYiF7-00000000d8b-2318;
	Wed, 02 Dec 2026 11:11:21 +0000
Message-ID: <a200a36d-0fe2-48ed-83bf-8d3ff558f7f7@samba.org>
Date: Wed, 2 Dec 2026 12:11:19 +0100
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
To: Ammar Ratnani <ammrat13@gmail.com>, Chuck Lever <cel@kernel.org>,
 lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, leon@kernel.org,
 linux-cifs@vger.kernel.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
 <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

QW0gMDIuMTIuMjYgdW0gMDk6MTYgc2NocmllYiBBbW1hciBSYXRuYW5pOg0KPj4gQW1tYXIs
IExlb246IGlzIERJU0NPTk5FQ1RFRCBtZWFudCB0byByZWFjaCBhbiBJRCB0aGF0IG5ldmVy
IHJlcG9ydGVkDQo+PiBFU1RBQkxJU0hFRD8gVGhlIGRlc2NyaXB0aW9uIG9mIGJhODhhMjhi
NDdhNyBjb3ZlcnMgb25seSB0aGUNCj4+IGNvbm5lY3RlZCBjYXNlLg0KPiANCj4gSSBjYW4g
c2F5IHdoYXQgd2FzIGdvaW5nIHRocm91Z2ggbXkgaGVhZCB3aGVuIEkgd3JvdGUgdGhlIGNv
ZGUgaW4gQ29tbWl0DQo+IGJhODhhMjhiNDdhNyAoIlJETUEvY29yZTogRm9yY2UgZGlzY29u
bmVjdCBpZiBEUkVQIGFuZCBEUkVRIGZhaWwiKS4gSQ0KPiBhc3N1bWVkIHRoYXQgYW55b25l
IGNhbGxpbmcgcmRtYV9kaXNjb25uZWN0KCkgb24gYSBjb25uZWN0ZWQgUkRNQSBJRA0KPiB3
b3VsZCBiZSBwcmVwYXJlZCBmb3IgdGhlIGRpc2Nvbm5lY3QgdG8gYWN0dWFsbHkgaGFwcGVu
LCBhbmQgdGh1cyB3b3VsZA0KPiBiZSBwcmVwYXJlZCB0byBoYW5kbGUgYW4gUkRNQV9DTV9F
VkVOVF9ESVNDT05ORUNURUQuIEkgdGhvdWdodCB0aGF0DQo+IGNoZWNraW5nIHRoYXQgdGhl
IGN1cnJlbnQgc3RhdGUgaXMgUkRNQV9DTV9DT05ORUNUIHdvdWxkIGJlIGEgc3VmZmljaWVu
dA0KPiBndWFyZC4gSSBkaWQgbm90IGNvbnNpZGVyIElEcyB0aGF0IG5ldmVyIHJlcG9ydGVk
IEVTVEFCTElTSEVELCB0byBhbnN3ZXINCj4geW91ciBxdWVzdGlvbiwgQ2h1Y2suDQo+IA0K
PiBJJ2QgYWxzbyBsaWtlIHRvIHBvaW50IG91dCB0aGF0IHRoZSByZWFzb24gYmE4OGEyOGI0
N2E3IGV4aXN0cyBpcw0KPiBiZWNhdXNlIHNtYmRpcmVjdF9zb2NrZXRfZGVzdHJveV9zeW5j
KCkgd2FpdGVkIGZvciB0aGUgZXZlbnQsIGFuZCB3b3VsZA0KPiBoYW5nIGlmIGl0IG5ldmVy
IGNhbWUuIEkgc2VlIHRoYXQgdGhlIHdhaXQgd2FzIHJlbW92ZWQgaW4gQ29tbWl0DQo+IDRj
YTc2Yjg5OTE3YSAoInNtYjogc21iZGlyZWN0OiBkb24ndCB3YWl0IGZvciBSRE1BX0NNX0VW
RU5UX0RJU0NPTk5FQ1RFRA0KPiBpbiBzbWJkaXJlY3Rfc29ja2V0X2Rlc3Ryb3lfc3luYygp
IikuIFBlcmhhcHMgaXQgd291bGQgYmUgc2FmZSB0byByZXZlcnQNCj4gYmE4OGEyOGI0N2E3
IGFsdG9nZXRoZXI/IFBlcmhhcHMgdGhhdCB3b3VsZG4ndCBiZSBjb3JyZWN0IHRob3VnaCwg
c2luY2UNCj4gdGhlbiB0aGUgZXZlbnQgY291bGQgZ2V0IGRyb3BwZWQuDQpJIGRvbid0IHRo
aW5rIGEgcmV2ZXJ0IGlzIHJpZ2h0LiBGb3IgYW4gZXN0YWJsaXNoZWQgY29ubmVjdGlvbiB0
aGUNCkRSRVEgYW5kIHRoZSBEUkVQIGFsc28gZmFpbCBpZiB0aGUgbGluayBpcyBkb3duIG9y
IHRoZSBhZGRyZXNzIHdhcw0KcmVtb3ZlZCwgYW5kIHdpdGhvdXQgYmE4OGEyOGI0N2E3IHRo
ZSBJRCBzdGF5cyBpbiBSRE1BX0NNX0NPTk5FQ1QgYW5kDQp0aGUgY29uc3VtZXIgbmV2ZXIg
Z2V0cyBhbiBldmVudC4gc21iZGlyZWN0IGRvZXNuJ3Qgd2FpdCBmb3IgaXQgYW55bW9yZQ0K
c2luY2UgNGNhNzZiODk5MTdhLCBidXQgb3RoZXIgY29uc3VtZXJzIHJlbHkgb24gaXQuDQoN
ClRoZSBwcm9ibGVtIGlzIHRoYXQgUkRNQV9DTV9DT05ORUNUIGFsc28gY292ZXJzIGEgY29u
bmVjdCB0aGF0IGlzIHN0aWxsDQpwZW5kaW5nLCBzbyBjaGVja2luZyB0aGUgcmRtYV9jbSBz
dGF0ZSBkb2Vzbid0IGRpc3Rpbmd1aXNoIGl0LiBJIGhhdmUNCnBhdGNoZXMgdGhhdCBsb29r
IGF0IHRoZSBpYl9jbSBzdGF0ZSBpbnN0ZWFkOiBhIGNvbm5lY3Qgc3RpbGwgd2FpdGluZw0K
Zm9yIHRoZSBSRVAgaXMgcmVqZWN0ZWQgd2l0aCBpYl9zZW5kX2NtX3JlaigpIGFuZCByZXBv
cnRlZCBhcw0KUkRNQV9DTV9FVkVOVF9DT05ORUNUX0VSUk9SIHdpdGggLUVDT05OQUJPUlRF
RC4gSWYgdGhlIFJFUCBpcyBhbHJlYWR5DQpiZWluZyBwcm9jZXNzZWQsIG9ubHkgdGhlIFJF
SiBpcyBzZW50LCBhcyB0aGUgUkVQIHVwY2FsbCByZXBvcnRzIHRoZQ0KZmFpbGVkIGNvbm5l
Y3QgaXRzZWxmLiBPbmx5IGFuIGVzdGFibGlzaGVkIGNvbm5lY3Rpb24gZ2V0cyB0aGUNClJE
TUFfQ01fRVZFTlRfRElTQ09OTkVDVEVEIGZyb20gY21hX2ZvcmNlX2Rpc2Nvbm5lY3QoKS4g
QSBwcmVwYXJhdGlvbg0KcGF0Y2ggbGV0cyBpYl9zZW5kX2NtX3JlaigpIGNhbmNlbCBvdXIg
b3V0c3RhbmRpbmcgUkVRLCBvdGhlcndpc2UgYQ0KZm9sbG93aW5nIHJkbWFfZGVzdHJveV9p
ZCgpIHdhaXRzIGFib3V0IDc2IHNlY29uZHMgZm9yIGl0cyByZXRyaWVzLg0KDQpUaGVzZSB0
d28gcGF0Y2hlcyBmb3IgSUIvUm9DRSBhcmUgaGVyZToNCmh0dHBzOi8vZ2l0LnNhbWJhLm9y
Zy8/cD1tZXR6ZS9saW51eC93aXAuZ2l0O2E9c2hvcnRsb2c7aD1yZWZzL2hlYWRzL2Zvci03
LjUvY21hLXBlbmRpbmctY29ubmVjdA0KDQpJJ2xsIHBvc3QgdGhlbSBzaG9ydGx5Lg0KDQpP
biB0b3Agb2YgdGhlbSB0aGVyZSdzIGEgbGFyZ2VyIHNlcmllcyB0aGF0IGxldHMgcmRtYV9k
aXNjb25uZWN0KCkNCmFib3J0IGEgY29ubmVjdGlvbiBzZXR1cCBmb3IgaVdhcnAgYXMgd2Vs
bCAoaXdfY20sIGN4Z2I0LCBpcmRtYSwgc2l3KQ0KYW5kIGFkZHMgc2VsZnRlc3RzIGZvciBy
eGUgYW5kIHNpdzoNCmh0dHBzOi8vZ2l0LnNhbWJhLm9yZy8/cD1tZXR6ZS9saW51eC93aXAu
Z2l0O2E9c2hvcnRsb2c7aD1yZWZzL2hlYWRzL2Zvci03LjUvaXdhcnAtYWJvcnQtY29ubmVj
dA0KDQpJJ2xsIHBvc3QgdGhhdCBvbmUgd2hlbiBJIGZpbmQgdGhlIHRpbWUgaW4gdGhlIG5l
eHQgd2Vla3MuDQoNClRoYW5rcyENCm1ldHplDQo=
