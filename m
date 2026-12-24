Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DD7606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 21:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RSkTRV2n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87C0B40526;
	Thu, 24 Dec 2026 21:11:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aqkUkpQOm9pY; Thu, 24 Dec 2026 21:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9B83B406FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798146703;
	b=cJC2DPfHJKWjyAN5kVtnafl2MPsZIsmYuuEPJlfxghKH1SZobvPy44MdZqdrA1RjvclL
	 pFLbVEm7BRHCcUQ8QDOvKnwFfrhGn/AeT/6T6aWgxKSuY6REaMGBx74nXdJmFQfEEHWHt
	 i67+svogPBnUQALz1papYscnG2urcx8j5px/xi3dGb3jRr/lJz2pxPqj6Gc6aCu/0ZeRo
	 1UONJvaL22pHh+sGLP/CFOYnBAB2hgVjvy5dZ8ivr6mEWhVoSqGS1tmD+w5C8nV/aWZY1
	 qh0mxx01QUiaJb0Op3cPPplwUCHdIxbEZVXkULLCZ+EhFyLfuHmyujM3sQu1ZypD6Hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146703;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=vkCt3mGdscQLp9jlp9OP3lwDNcwAlm7OdrUIBfyiklA=;
	b=bXGCMozVdPcj3gvRRPvQuvWcoJIkBCLjrKQQRcKs7hrEh9FQVlyxHEOIZUNK73CxWTgS
	 19FnQ2YgKQT8aEBsoZOXvjFnMTvOj8GL+4RTPDY4cqfajQmL6GnA3SqddfENov46j82zY
	 91uJ4jIWzbKsQGtUnuIGxVd194PbxYevbefNgoVMvcJ7KKOIxWjb13sBqgNDA1987g2IK
	 uJql6xP2/7bGaF5PUqQOM0zOkD20Tx66RiVoLttTQDfstme0+tWx/pYK3C0iJkUE9e2fL
	 utlcU0Cfb4bmTo4yKFDXLRPe+6PyGbLVQAyS7Cg64Nyk5Ut8chzG+0+u8Tv0seivjdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798146703;
	bh=vkCt3mGdscQLp9jlp9OP3lwDNcwAlm7OdrUIBfyiklA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RSkTRV2nT/XUP4VQ/CX4Y73zgbhoGVrzEP4wCAe/Gk1EYyjlZp1cZ9qLLPqCu+VYA
	 Ds6xooPlD9vyonsm/2LYs6lu9z7v+aR38n77MhwjvnMHECY/PJ1PQB7UAQPedGUnJ1
	 iPtMyZAyYipUsL/3eWcVTrSuYeLnB9/44dsOda5x6DmrdT+VRq6I8XLZv2RuvRErnR
	 2wrOQqNYJw7h6ZxRWshqzM698tkRPsKn4RMfaFtGxHm23byTExWLwil3De0/vpeKUk
	 VvKUdt+jBWmc9uTnWxMwxONJsPY6k6Jrx1KVY6SI+9FSH+pEkTb26foA3pkt8ag/YG
	 iXwgXucwM9xmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B83B406FB;
	Thu, 24 Dec 2026 21:11:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EC69D75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:11:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DE55F406FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RD_WE-XDlsZB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 21:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1311F40526
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1311F40526
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:11:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id CE08978034E;
 Thu, 24 Dec 2026 22:11:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 24 Dec 2026 22:11:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:11:37 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <6f2e0bc88f36c80f7c70295f4d6ef846cab4a433.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
 <6f2e0bc88f36c80f7c70295f4d6ef846cab4a433.1797096534.git.giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <cf3c68f5d45206148d8c431339900114@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 01/12] package/zlib-ng: fix illegal
 instruction on ARM CPUs without FPU
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 19:49, Giulio Benetti wrote:
> When CMAKE_C_FLAGS has no -mfloat-abi option, zlib-ng auto-detects the
> ARM floating point ABI: it first checks if the compiler accepts
> -mfloat-abi=softfp and, if so, adds it to the compiler options of all
> the files. Buildroot passes the floating point ABI through the
> toolchain wrapper, not through CMAKE_C_FLAGS, so this always happens.
> 
> On a soft-float toolchain, -mfloat-abi=softfp lets gcc use the VFP
> registers, for example to copy 64-bit values, in deflate.c, inflate.c,
> trees.c and other files. On a CPU without FPU, like the ARM926EJ-S,
> any program using zlib then crashes with an illegal instruction, for
> example in zng_tr_init():
> 
>   vldr d7, [pc, #192]
> 
> Pass the floating point ABI of the configuration in CMAKE_C_FLAGS, so
> that zlib-ng doesn't auto-detect it.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I applied the series to master, with minor changes and with the
exception of the zlib-ng test (see my separate email).

Basically, I:

- switched Python str.format() usage to f-strings,
- moved the "sleep" calls from the target emulator to
   the host test controller using time.sleep(),
- updated kernels to latest LTS 6.18.71,
- removed some version banner checks,
- changed some use of "[" to "test"

For the details, see the commits in the Buildroot repo.

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
