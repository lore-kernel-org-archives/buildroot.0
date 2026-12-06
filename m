Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CACA606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mZYi59kX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23D5440692;
	Sun,  6 Dec 2026 18:00:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id th-QdMG_yX5o; Sun,  6 Dec 2026 18:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 268214062D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796580040;
	b=Isvhm/7RlpeQAGEsIQliX+KS0Xbkjr7NDvRthul8Xh/WsHpe9YGr8w8vZxefm72flzCH
	 YVJ5ouEMBoi5uC4/vw26wdHgXzMiepzzIiaeopqnc04efHYUTmxRvPt8dU9WXhXQSYywW
	 jbnVoUK4iG6QZxdHL22pyo+cUr/nUYJa2DFcGsWE8LDOzPz585vbLnebymTKSh9UWy85r
	 vGnCgwqK7OIup4S6VjxCNT33N99aC3O9ogFiKYZ5cqPm32WvWWhujh4qLNTeJTTjoLi1u
	 ylExAQfXXbY4OJ30cXtjfDECShV5QHjSYOuqqe38LIM5atKrdNq3Pxaq6/FHWcQGZhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=lAjqAVncea/a0PrdwjGcEETmAZV9Acbi/MtS4uuLFRg=;
	b=Z/xYYsE6BJX3osVywRH0Cam0e5iYpf6rKrgVfI9Fl0c208Xi4Q8QwUfkOvOvfAUvbW/r
	 eSj1sQsvxjQeCE0laX/AVBez3mz4QJAQHj8tqWSISK/O6aYIuy0USCBAp8DUBgacp2Aja
	 MFKQPcOcWSrE4NGFL5YPSK/CE7F+li68USavGpcak6aGmmqGKYgjtbgO0ZFxCsciYZKga
	 leLqEJZ/xCIU0wOqi18PZbH8XHbCezPD/BsQCvoxG+47amNbJ5SdVtqkg/g6MzXtzzljR
	 bnhV4XHK1KTpXMhPCS+n8ZHMEQzbHQRVlbO9KY1k14Nv/in7pk4GCJuRKn8/umUJk7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796580040;
	bh=lAjqAVncea/a0PrdwjGcEETmAZV9Acbi/MtS4uuLFRg=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=mZYi59kXGDWSHEqLhZpTiL4OsYwtRMtKcrvQQjHNIn8ahXjbpzk8/62cOppLQZTTH
	 FotMv7M6SANZFi0GYtlSxreZeZ5vQPTLrv5POe/uudFlFhtZdfY+zS4zYQ9jqHRQle
	 IsrtmZU72vOMXWXmoFiik3sZISCDnU8oytRog81WuVzhkX5YHntZCN8tOB3Cqcu7fb
	 rTJpwR8gERlGOsnnhcA/TgcNhzBFGBlN3A8BOzPrMRJcaxkYlwGAkU2SoZDfRC7Vd8
	 Z8spKmgeZkIIaYOwQC4sspEjU1GU6c+8DPF7ijm3ZHZ6e4EvTFxughb7+tlYcYAnfl
	 Gl1oW427dITtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 268214062D;
	Sun,  6 Dec 2026 18:00:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C5B49472
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:00:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ABB5E4062D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:00:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M9QfDDcPb2Zs for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:00:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB68E40629
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB68E40629
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:00:36 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 357492C8003A;
 Sun, 06 Dec 2026 19:00:34 +0100 (CET)
Message-ID: <9954ea2e-3718-47be-89f2-e66f10206629@bubu1.eu>
Date: Sun, 6 Dec 2026 19:00:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-7-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-7-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 7/9] package/tpm2-tss: prefer mbedtls over
 openssl when enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 12/5/26 19:02, Giulio Benetti wrote:
> Config.in selects BR2_PACKAGE_OPENSSL and forces libopenssl only if
> BR2_PACKAGE_MBEDTLS is not enabled, but tpm2-tss.mk picks the OpenSSL
> backend whenever BR2_PACKAGE_OPENSSL is enabled. So with both mbedtls
> and LibreSSL enabled tpm2-tss is built against LibreSSL and fails:
> 
> src/tss2-esys/esys_crypto_ossl.c:566:26: error: implicit declaration of function 'RAND_OpenSSL'; did you mean 'UI_OpenSSL'? [-Wimplicit-function-declaration]
> 
> Use the mbedtls backend when mbedtls is enabled, as Config.in expects.

I believe Thomas explicitly changed this when applying the patch add 
added mbedtls support:

   Changed to:

   +ifeq ($(BR2_PACKAGE_OPENSSL),y)
   +TPM2_TSS_DEPENDENCIES += openssl
   +TPM2_TSS_CONF_OPTS += --with-crypto=ossl
   +else ifeq ($(BR2_PACKAGE_MBEDTLS),y)
   +TPM2_TSS_DEPENDENCIES += mbedtls
   +TPM2_TSS_CONF_OPTS += --with-crypto=mbed
   +endif

   My reasoning being: if a configuration exists with openssl and
   mbedtls, it will continue to prefer openssl as the crypto backend for
   tpm2-tss, and only configurations that only have mbedtls would use the
   mbedtls backend. This preserves the existing behavior.

Which this patch would undo.

I've sent a patch that keeps this preference intact and cleans up the 
kconfig logic instead. (you were in CC)

I've marked this as superseeded in patchwork.
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
