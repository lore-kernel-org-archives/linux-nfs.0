Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805079;
	b=dHaE9tKLA0cxGAOK6IYF/Dscpf1iisGxjxPD9WhUdDdjEbNMgKsA+ZOC1ZiqMYAxOcce
	 qbUne4FFNvZi9EhdqwK8zJVopfGW0RyEGGVxA5oQ7PEWx/ufw2FxXVU94C0MWelX+KB6k
	 vXvvAZm1BL0NK9QkTimY3N5BhWXjUhHG+CO9YbzlOBO2GOK/FlhoY8122uVhdJqEfn5Vi
	 Z7dV23CtDrSv7yTXUkMr/4nmAQakzmek9q4qLjaMFSefo0lO8BZouicLmED4uryMpmrFK
	 1r70OFV2NlUzZl4xd77zg0C3FykLAVQjDN6QNpSxh0awan3fjJh9i0/+eXHgLEmSzNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=7z+ZImd4wkmWyfvgxa1y0n3oPmpjJxnQ8uzfgAZZ398=;
	b=MhXvUJnumFx4n7cwObpjR/vhJNNt7J2pUccqKvq6qM2TuaTV7lV7lXdJIUpRP87NUFcG
	 7Kmq36wSQBIBASlCmRwx4VZNJOmBocNSj3WKFXxMLXXbX0072vydeuvAnxmHzMKuWKODj
	 uGBAo3f0SMmrjY3rTn0Ex8qyOZw780CkhgDYM/VHnpBFb/DSiQH7NKSq6Q6fVULdK1r6/
	 LVVPB32EM+JnH+R5WVg+WmXPiTJKYT8bfHPF0FOXAvcqB7CoLVxMRwz7fP4h6SWnKlCyt
	 ap6xKRYvGc7VEG3nWO6qBSioKxxekFrA1uyb8wK3s5Uo/ImdppquA+f0/iy+sSqOQ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmUJfNB7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MY0+hyuy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104AB606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 08:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmUJfNB7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MY0+hyuy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796805077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7z+ZImd4wkmWyfvgxa1y0n3oPmpjJxnQ8uzfgAZZ398=;
	b=VmUJfNB7gSR7qk2o8iScJdDLIKF03bpTTx7BTCz/2IPWfpqKBGnrJQD/sC+ZcFLSoi/DUe
	hQYw8ffGAQsRckyn/IXDOqdpnCVXvxPHSqy3beiLmgGahOAjEQ+c4gOLXFtuhDao2Xcok/
	B5jbFLAB5U9OY4cSgfSBTiv2zTm1iqA=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-5JBzrfiMPx-y7Ps6czbWTg-1; Wed, 9 Dec 2026 08:31:16 +0000
X-MC-Unique: 5JBzrfiMPx-y7Ps6czbWTg-1
X-Mimecast-MFC-AGG-ID: 5JBzrfiMPx-y7Ps6czbWTg_1796805075
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9213659143bso15339836d6.0
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 00:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805075; cv=none;
        d=google.com; s=arc-20260327;
        b=kIw43g0VzXqs0FU5Fgg8k3S9JpeREvC+xhuZ6DePz1pzG1X+Rbd4NFK+guA2b9E60T
         /EZqSy49cFlQwo4mkD8o3lw676L4X6Xy9Va8A16GdQzGeFkHJx0LXYfNKd8LUk308LcL
         ZpbVAgidEUD02Um4woVsFxRvZHdwNxXxcQcUq4zkDTPSC0WhKqOm4kY0YwKaaDb5bZd1
         XZTBiAHIx6nZXnkk7TTfY6dvkjAnXpf42UV7P6TDKZE8XpJDbocSkKkeZYuGmoVJHOQ7
         1hYWJ7IBtzHdzvRFWGxpjNhJ6VdwUQScTUVqAJWwI8nzDCUvroCsoJdDt2XEGdk4DM6d
         LakQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=7z+ZImd4wkmWyfvgxa1y0n3oPmpjJxnQ8uzfgAZZ398=;
        fh=wCOHZocFD7ezqt89ljrNxlmFHsuCVTBAffUJDyLNFX8=;
        b=otIE/E3m50RLEj/01tj+Pkiu1J26A+/+6ut78C426lIK97evwL0Unw1VCC9KKiorx7
         dkxmEpaQP9BstVdYwZxRx7wArKOrTnRDYigx746qZZX4rENiUZrcZmeAuhpyhHZjqnho
         GGafueZzAToyPO3RU8GsvQ8rz91aGurMfWbP344rXr/YJS+e8NqUU1ZG32SFHzraXCQA
         udk34ggM4zA9YgsBnCBcJwxXKSLBsDMcAEzwBS7TrRxbKINGHnDKwGN4vlNwtRNq2RZl
         YRp2nmfo0ChxFWRqt6DD3ClvMr+34eGpOQ1bs0RtMO4fK91/Owxvk+IpPb23iflyG33k
         UO7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796805075; x=1797409875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7z+ZImd4wkmWyfvgxa1y0n3oPmpjJxnQ8uzfgAZZ398=;
        b=MY0+hyuyIc3/oeux4oY4xTpPgnbT0GhaPWEAngTsG0rl2Z1yVeWuidjb2ZH6N4MK/G
         lNUFrL1U5HYUQO1dFySbUIW1x2nuOerfixij/hdJir7J8Ch+Prd9BgjIpC7eO+2H4eLe
         av9QZ6oPWHySdJ26assFY+/K8LimKtpwI6aa9lZqw28jJz1HWy5v+WJyg9pOmFCzU6MS
         OG2OuhbPURCAx+egFMCpNNJeXjw29nTutpEFhcDuG5waqS/VrnNMoOtkw38o8/zrrtLb
         TSWbpPY0mXDuStmGPIw9ss2GHkfv/gk75sdj3NXE0lON57hUKCCoc0sfVJrw8Z2PbZwC
         XuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805075; x=1797409875;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7z+ZImd4wkmWyfvgxa1y0n3oPmpjJxnQ8uzfgAZZ398=;
        b=KtNvLzvrrLwzCAKugGxcHwBZF00vVkiokplzl+7S3ANa2kMyRRVX7zw/BrCsp32FPH
         9P0px7AK9GGW1ZUERBjzGpkb7ZeRhbpJJRRTjDl5h55CSc0OZ+WhQ+vEVfM1zjvs4U6k
         QzrI1ddCN5uqAgieivkeByOZiJt+u4XOe+CmB8FChQaUbvp+8txzwAsayWNgz3EuVoq/
         w00v/0UoVJH6T6Gpym7e3yq1WKHoT4D0ARYdc79pOpU3a8sO2LJBsegHReHrWEVlukuE
         Ieljj4qJoaofhCZ68ykIDACcZyWZNsZ194jl0qteMpvZIZOqbTsC3NqQFH6LBtftn56f
         swBw==
X-Gm-Message-State: AB4q+uEcRQXVSjx7uPynRyzwXRjz2KhWlb/m7JEP8hG0IXGxsGtOic6q
	1zYGh2dY4Cdx99+Ehd/dEDDGD4ba7u12z0hWHEz4ZTxswhofHlDjlAXyDlrWDeLTZNNxUsbtXes
	SCjagKva2+oEZcu1duxRYVUIGQjdQVPIup9uNGfsyfeOuY5t+QJLQU+kyk06dKVsjUeBBPzU9g4
	/I4hMpddJq8JpzfYmCy58m4WSRmHLzAeNtTDr4JcUrglqjiDk=
X-Gm-Gg: AZFdTZcU0ev5YKcEuXHaPpynLIwyWfpWhImpCeEDnU/xhQyDIhAs5w16GeqRgrj7R7X
	7+yGvApMOr10V169jyepKKefwLt+043pUmzoHUFrC6bWvolIqnOjWJ7erxnY4D1elhN5rpjLFKu
	708htY94GWjAXrqm0A6nL9NldIpKy6CYSkqwczJ5UJrmKjNoAB7pKXlVI3v6s=
X-Received: by 2002:a05:6214:428d:b0:921:7815:2632 with SMTP id 6a1803df08f44-923c372c128mr26297296d6.57.1796805075382;
        Wed, 09 Dec 2026 00:31:15 -0800 (PST)
X-Received: by 2002:a05:6214:428d:b0:921:7815:2632 with SMTP id
 6a1803df08f44-923c372c128mr26296956d6.57.1796805074820; Wed, 09 Dec 2026
 00:31:14 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suhas Athani <sathani@redhat.com>
Date: Wed, 9 Dec 2026 14:01:03 +0530
X-Gm-Features: Aa3M54p5jhg6tXZN3Uo36pEgwg4p_aC17nGB2ij088o6Qz1PDgQbEyuvzAwOKDQ
Message-ID: <CAHZzugapKzH3JRs+uegvsUoWmQvegWwi8Yyq5A79-7B_OL0drg@mail.gmail.com>
Subject: NFSv4.2 client: DELEGRETURN before dirty WRITE on write-delegation recall?
To: linux-nfs@vger.kernel.org
Cc: Frank Filz <ffilz@redhat.com>, Kaleb Keithley <kkeithle@redhat.com>, 
	Venky Shankar <vshankar@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I have a question about the Linux NFSv4.2 client=E2=80=99s ordering when a
write delegation is recalled and the file still has dirty data in the
page cache.

RFC 8881 section 10.4.4 -
https://www.rfc-editor.org/rfc/rfc8881.html#name-recall-of-open-delegation
-
says that on recall of an OPEN_DELEGATE_WRITE delegation, the client
should flush modified data to the server (and commit as needed) and
only then return the delegation with DELEGRETURN.

In testing against an NFSv4.1/4.2 server, I am seeing the opposite
order when the holder still has unflushed dirty data:

1)Server sends CB_RECALL
2)Client returns the recall successfully
3)Client sends DELEGRETURN
4)Later the client sends WRITE (and sometimes COMMIT)

This showed up in two setups:

1)Two Linux NFS clients: one holds a write delegation with dirty data;
the other opens the same file and triggers the recall. The conflicting
client often sees an empty file (size 0 / no READ), and WRITE/COMMIT
from the holder arrive after DELEGRETURN.

2)Linux NFS client vs a CephFS/fuse reader of the same file: same
DELEGRETURN-then-WRITE order; the conflicting reader sees empty
content.

The server appears to process the compounds in the order they arrive;
this does not look like server-side reordering. The NFS client in use
is a real Linux NFSv4.2 kernel client (not pynfs).

Is DELEGRETURN-before-flush-WRITE the intended client behavior on
write-delegation recall when dirty data is still only in page cache?

Thanks,
Suhas
