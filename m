Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527080;
	b=ylcFH/UmQRNp49NruF7FCUaRbXP+KnRwQFcIrIEjfqreRUlyip6YWWdJORFMmA7d2R3n
	 BpYnVGwThS8rYvWJR6z+HI4vxXSQ5V7SvcMJPIbN6IXOA1iMeHNQ+uKcPHzJfzVVVMdx2
	 FBD667MGBj9XcAIzMNi8yneU9kmavUaMqY0mGC/SiT8KNPTMEWRQehXE4a6NVREX5pW+1
	 2SLgiitqV0Zy0W8V6vwBxTPAMs5x48rN2i4nxZA4/ZFAp8DibNAWVv9xPapIHl3wlaGVm
	 TzxtAAA18iYRjHV9ri/GeOMS/rzIcHBjKbRYoheY4W9EMfZCA52u6XC7nksxjJBganw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527080;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=X/CRN9a79SO2Q09EKvuTl+UrIpYwjGJVdNeJGtPo2Ko=;
	b=mXek9n8r8VePHDUKwdgP3ntQlHkNk2kUVG/R8AxOwYinXAWCxwHn216BYNGjMlczL2GN
	 XyCEFiQDrNkutP7AVu8z58T920Jy+VlRWyCzQiYsX0oPSq+55PgdH6x0UsRs7eB/NsLMe
	 lLggkXoEFYXX6M69+/Z3eInm3E5hkkJz9zbML0pTEMNeYiJAVxOrDXYTQyn5Avhkm9X1Y
	 5dXLnvoN4Yfj9rmueiP+6A74GvwAa+ARse4cLyfZM4/29NHkFx54AlR/N5TqC9eKKnFXK
	 GRpxdUlpt9kQ/iFdf8gnxytLaW45QDI3TrBO/icV3IA4GitL5t8kCOPpzHQin1gNqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACXDSula;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86115606A842
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 17:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACXDSula
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45F91F000DB;
	Thu, 17 Dec 2026 17:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527080;
	bh=X/CRN9a79SO2Q09EKvuTl+UrIpYwjGJVdNeJGtPo2Ko=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ACXDSulahl0ORFMeBDT3QGzOJK2tW4tHHdgkwrxAY3e/sI5zdkj7i+/44Um1/nff2
	 rwDhDcQOPxEt3UcOoDxTqFCZyP32iPE5CAZtEM/3mswVMcD661wTZ2RF6hcpKpYpsp
	 QcjEJE8z9lVSW+P2z4nqVi7sw5qPAPddRdZTatK2IRW2drnm/n+c30mHNSXyvoqv1+
	 dDNeKvJ3zEpCGkJOuOHBHT4F6vByam0qacBOWPbHOYAgtZO18oZNeRAUIdUcwtf2SB
	 9I0FJPwhRiGUOFQ3r3YIsdf1DloGf5q7d6UN2bXngzfPBULQtUIZ/9qOFg/JT3JUHN
	 GRvKmYWq/aSwg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 2FFCDF40066;
	Thu, 17 Dec 2026 12:04:39 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 17 Dec 2026 12:04:39 -0500
X-ME-Sender: <xms:JxYka6CuVjk9jo3426WglfUqxzCZysIM3a5SmO5GeWbeTlxNhAzwyw>
    <xme:JxYka_Xt2uFmkkdlzcaS76bBX7I9bM4UliNtHvkhNNeEA8nbdNYzQGkKi4p9cndh6
    uXYEKUpqRV3vIe6P2Wj3SxogylOJlHM9G_aDt4moQz30zglkpdUyJE8>
X-ME-Proxy-Cause: dmFkZTGNLI1ZfW//sgM373J2HaW1VXXACv++UAuD4w+a7+tBJftmTNAkhUPitdVkS9Xr9h
    prM9Hc4+gkmSwahB4SVFzQis61B1QpjSJb6ul9FAR8WrWyfcxW8YT7m6b2Z1ivYgxlQd8E
    h7tK7QDPgch4kmHRxIT0/pK/76fOThPmvx9uCERtxxBrm691M8DBlM6yH9CHcRIdnXIfRD
    vQ1rSktnCeOgsQHO9JmTj79QL/dLDZgLok6ufA6xoeEYwNocpURadZ276BCjpf1V5znAed
    Rt3R2dVH+V8e2dB7Y6CfCG+exAI5SlTpQjLJsLXUyq1G82ktTyWWPEXue+dB+hetq08WAP
    CeKUIFm/2G3pmu7KZdBfPLG9Q6YnVM9yTikyadNmkMqGRdOdGByX+80Rx8qdSpJMapE5XY
    HnacaSqmOr2I0JT8WoRIRBn5U9JDHncY785PbIJq4p/djIGa7GL7DU8WySEnQMtknK7wMW
    OAwQr2haEs9KRx+FiqyG1BZAfFvcbI16d9WIcwUEfCF8IFmSlsOSDeZ5JOI5EDkE6DGg8o
    WBrlXzID72v4uSnKPt6Grik9o0Es1JN6Zdk0gSNmPMTADqT4gjU8TseoPyvN3MiHlNNE8D
    xyuWbyYid94UEuYU1MoILHVheqK+BYUFMFsUsfqdQi6V1NMlkCqpeWFxzTWg
X-ME-Proxy: <xmx:JxYka_GrSAbcMRpTP4X6reDs9QYi8eYszwgm-c7NIUipLhA8qEAkbA>
    <xmx:JxYka93lOP3FYGj0HMJvtfTJ_ezuhBIikHgUzSDF7spDeydH_2Y0Vw>
    <xmx:JxYkaxMqkLIdyQH_ywTyx9Hbay_1Hn88qmmzOpKhO73L8eux5K6KMg>
    <xmx:JxYka85Vr9SC76GPPm0Sy5EWafRXRmt62S7aor30Fe0TOfg5vwUQaw>
    <xmx:JxYka73k3ynTpQ27BxkWAnyRWx-faDlIbnsx6agD_4qwQQOvkmZCFW1e>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 0C59D780070; Thu, 17 Dec 2026 12:04:39 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A17-7EzHAc1N
Date: Thu, 17 Dec 2026 12:04:18 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Shawn Shao" <shawnq1@163.com>, linux-nfs@vger.kernel.org
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
Message-Id: <7722a2b3-cbf2-4435-a4d8-30fda44abbf5@app.fastmail.com>
In-Reply-To: <20261217145549.3923415-1-shawnq1@163.com>
References: <20261217145549.3923415-1-shawnq1@163.com>
Subject: Re: [PATCH] SUNRPC: avoid quadratic Kerberos RRC rotation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Thu, Dec 17, 2026, at 9:55 AM, Shawn Shao wrote:
> gss_krb5_unwrap_v2() applies RRC by repeatedly rotating the XDR buffer in
> 32-byte steps. Each step walks the token, so a large token with a high RRC
> requires work proportional to the token size times the number of steps.
> An authenticated RPCSEC_GSS client can keep an nfsd worker busy in this
> path before the private-body integrity check rejects the request.
>
> Use an in-place linear-time rotation for large shifts while preserving the
> existing small-shift path and modulo handling for every 16-bit RRC value.
> Propagate XDR buffer helper errors so malformed buffer layouts are rejected.
>
> Review of the XDR rotation path found the repeated token walks. A QEMU
> NFSv4.1 sec=krb5p workload confirmed the impact: eight clients sending a
> high-RRC token with an invalid private-body tag delayed an unrelated lookup
> to 6.6 seconds, while the RRC=0 control took 6.1 ms. The patched high-RRC run
> took 4.1 ms.

So... not a pre-auth attack, but one that a MitM can perpetrate against
either an NFS server (unwrapping Call messages) or an NFS client (unwrapping
Reply messages), since the RRC value is in the clear.


> The proxy modified the token; the kernel was not modified and no
> error injection was used.
>
> The fix was tested with the valid and invalid high-RRC cases and KUnit 
> coverage
> for all 65,536 RRC values and segmented XDR layouts.

What KUnit tests were run?

One more comment at the end.


> Fixes: c52226daf553 ("rpc: handle rotated gss data for Windows 
> interoperability")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Related reports: CVE-2026-89542 and CVE-2026-89541 address short-
>     token and length validation in this path; this patch addresses 
> repeated
>     RRC rotation.
>
> net/sunrpc/auth_gss/gss_krb5_wrap.c | 119 +++++++++++++++++++++++++----------
>  1 file changed, 85 insertions(+), 34 deletions(-)
>
> diff --git a/net/sunrpc/auth_gss/gss_krb5_wrap.c 
> b/net/sunrpc/auth_gss/gss_krb5_wrap.c
> index d3f61c4b5a137..74cb63c597e2c 100644
> --- a/net/sunrpc/auth_gss/gss_krb5_wrap.c
> +++ b/net/sunrpc/auth_gss/gss_krb5_wrap.c
> @@ -39,58 +39,109 @@
>  # define RPCDBG_FACILITY	RPCDBG_AUTH
>  #endif
> 
> -/*
> - * We can shift data by up to LOCAL_BUF_LEN bytes in a pass.  If we need
> - * to do more than that, we shift repeatedly.  Kevin Coffman reports
> - * seeing 28 bytes as the value used by Microsoft clients and servers
> - * with AES, so this constant is chosen to allow handling 28 in one pass
> - * without using too much stack space.
> - *
> - * If that proves to a problem perhaps we could use a more clever
> - * algorithm.
> - */
> +/* Temporary storage used when reversing a segment of an XDR buffer. */
>  #define LOCAL_BUF_LEN 32u
> 
> -static void rotate_buf_a_little(struct xdr_buf *buf, unsigned int shift)
> +static int reverse_xdr_buf(struct xdr_buf *buf)
> +{
> +	char left[LOCAL_BUF_LEN];
> +	char right[LOCAL_BUF_LEN];
> +	char tmp;
> +	unsigned int start = 0, end = buf->len;
> +	unsigned int len, i;
> +	int err;
> +
> +	while (end - start > 1) {
> +		len = min_t(unsigned int, LOCAL_BUF_LEN,
> +			    (end - start) / 2);
> +		err = read_bytes_from_xdr_buf(buf, start, left, len);
> +		if (err)
> +			return err;
> +		err = read_bytes_from_xdr_buf(buf, end - len, right, len);
> +		if (err)
> +			return err;
> +		for (i = 0; i < len / 2; i++) {
> +			tmp = left[i];
> +			left[i] = left[len - i - 1];
> +			left[len - i - 1] = tmp;
> +			tmp = right[i];
> +			right[i] = right[len - i - 1];
> +			right[len - i - 1] = tmp;
> +		}
> +		err = write_bytes_to_xdr_buf(buf, start, right, len);
> +		if (err)
> +			return err;
> +		err = write_bytes_to_xdr_buf(buf, end - len, left, len);
> +		if (err)
> +			return err;
> +		start += len;
> +		end -= len;
> +	}
> +	return 0;
> +}
> +
> +static int rotate_buf_a_little(struct xdr_buf *buf, unsigned int shift)
>  {
>  	char head[LOCAL_BUF_LEN];
>  	char tmp[LOCAL_BUF_LEN];
> -	unsigned int this_len, i;
> -
> -	BUG_ON(shift > LOCAL_BUF_LEN);
> +	unsigned int len, i;
> +	int err;
> 
> -	read_bytes_from_xdr_buf(buf, 0, head, shift);
> +	err = read_bytes_from_xdr_buf(buf, 0, head, shift);
> +	if (err)
> +		return err;
>  	for (i = 0; i + shift < buf->len; i += LOCAL_BUF_LEN) {
> -		this_len = min(LOCAL_BUF_LEN, buf->len - (i + shift));
> -		read_bytes_from_xdr_buf(buf, i+shift, tmp, this_len);
> -		write_bytes_to_xdr_buf(buf, i, tmp, this_len);
> +		len = min_t(unsigned int, LOCAL_BUF_LEN,
> +			    buf->len - (i + shift));
> +		err = read_bytes_from_xdr_buf(buf, i + shift, tmp, len);
> +		if (err)
> +			return err;
> +		err = write_bytes_to_xdr_buf(buf, i, tmp, len);
> +		if (err)
> +			return err;
>  	}
> -	write_bytes_to_xdr_buf(buf, buf->len - shift, head, shift);
> +	return write_bytes_to_xdr_buf(buf, buf->len - shift, head, shift);
>  }
> 
> -static void _rotate_left(struct xdr_buf *buf, unsigned int shift)
> +static int _rotate_left(struct xdr_buf *buf, unsigned int shift)
>  {
> -	int shifted = 0;
> -	int this_shift;
> +	struct xdr_buf subbuf;
> +	int err;
> 
>  	if (!buf->len)
> -		return;
> +		return 0;
>  	shift %= buf->len;
> -	while (shifted < shift) {
> -		this_shift = min(shift - shifted, LOCAL_BUF_LEN);
> -		rotate_buf_a_little(buf, this_shift);
> -		shifted += this_shift;
> -	}
> +	if (!shift)
> +		return 0;
> +	if (shift <= LOCAL_BUF_LEN)
> +		return rotate_buf_a_little(buf, shift);
> +	err = xdr_buf_subsegment(buf, &subbuf, 0, shift);
> +	if (err)
> +		return err;
> +	err = reverse_xdr_buf(&subbuf);
> +	if (err)
> +		return err;
> +	err = xdr_buf_subsegment(buf, &subbuf, shift, buf->len - shift);
> +	if (err)
> +		return err;
> +	err = reverse_xdr_buf(&subbuf);
> +	if (err)
> +		return err;
> +	/* Reverse the two parts, then the whole buffer, to rotate left. */
> +	return reverse_xdr_buf(buf);
>  }
> 
> -static void rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
> +static int rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
>  {
>  	struct xdr_buf subbuf;
> +	int err;
> 
>  	if (buf->len <= base)
> -		return;
> -	xdr_buf_subsegment(buf, &subbuf, base, buf->len - base);
> -	_rotate_left(&subbuf, shift);
> +		return 0;
> +	err = xdr_buf_subsegment(buf, &subbuf, base, buf->len - base);
> +	if (err)
> +		return err;
> +	return _rotate_left(&subbuf, shift);
>  }
> 
>  u32
> @@ -187,8 +238,8 @@ gss_krb5_unwrap_v2(struct krb5_ctx *kctx, int 
> offset, int len,
>  	 * doesn't want it checked; see page 6 of rfc 2203.
>  	 */
> 
> -	if (rrc != 0)
> -		rotate_left(offset + 16, buf, rrc);
> +	if (rrc != 0 && rotate_left(offset + 16, buf, rrc))
> +		return GSS_S_FAILURE;
> 
>  	err = gss_krb5_aead_decrypt(kctx, offset, len, buf,
>  				    &headskip, &tailskip);

A single-pass mechanism would be simpler, in my view, and just
as easy to backport. That would introduce a potential memory
allocation failure here, but that failure is probable only for
large RRC values.

Can you put the XDR helper error propagation in a separate patch,
since it isn't needed to fix this bug?


-- 
Chuck Lever
