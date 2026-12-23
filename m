Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111F3606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gt7UKqlC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eQnqRNaO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4C7260ABC;
	Wed, 23 Dec 2026 08:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TqPAeDI_N8aE; Wed, 23 Dec 2026 08:55:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0203160ACC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016140;
	b=UReTm2elaFqEKepWwWwlgbQ9e/W/+9yV/djbJt9Qpg9Pm/VPlre96PPEqnCtps1WIUOb
	 aey/kmI3uWwjLwHGskgiqgMjPkggBQGtyyC3YkWrYEXfKWAY8TDUasTXt1SU7iQJsOnqj
	 w4IZCbHRvmSRq8gldksakHFjMzQ6iSf4PJf5yPikDfRAYItX/pxfYzqOjn/Esz3M70/ri
	 eVyaQGNCT8bar2i8MEbUfkUQdswY5UTdj+x0oPkPFSGPLc0crNNCRjW0GxPgc7scAHVEl
	 UQGTBunpGIlT5+U3qovOTYMBEy4j37wrmgMcrpk54pC2YWacfvfBJ8haApbBmmJGImA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+p8d/enbbcsdKF0348wqTyv6VTY0j2sDq+jq3P/DkkQ=;
	b=bnhzOCxngaFPIKAEfRwvlMZ4/upL3/bNpc68Wk1yGwR0KRTFpS/vqcVOy655OZ+DU2kS
	 vsPGAmYpFL+aagBukS7nFk4gypO+mISZ1gtiqsscpZGLvaG7XkNvxvvJN2K9ZcCajZNEU
	 bQF1OP7cKTf6D5Qr59YUKU7sRvimKBvm/+rOBhDDQmwgZqPcL8/id2MBHwFuSFqUWJBH4
	 /Q7ZTkKYZUBpWwxDXCZEYwWpGXQiW4OBTvrj6QGReJ7WuP9vxiX0oPI9Qah1/YvRKUce9
	 WKCWcvpLLCr0Qo1nYbRQQk/N3RhYAFCUx4255vc/fYRLqeujY4ky00regbLahH+aILA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016140;
	bh=+p8d/enbbcsdKF0348wqTyv6VTY0j2sDq+jq3P/DkkQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gt7UKqlC4u09YmIE34pHrpeA/N2OEEgAPTkgu4pF/NSJ3HIHKCHHRTPsM2NgUalfX
	 /bMgspYYfw6TegCEUjsKLly7M2gGT0VI0ABE7kzXppuh9uKN/V8qfGzknIfeAyxQsI
	 uRXPIen44tHrmK680KEUqD9TLoX5OPUV8xkGRhEMWN8F+unxTw+6vYCMTfaywWn9T8
	 dUAHFAZvAwFxKkbtahdKn3mbh+8MO3YFCMJ/4OqU3aowChuFgVtzIfrfyFl4eR8npI
	 Qu/c7Rf+cwWEcDrPcJoQpo5TBXY85RoObDvrXE7uHokGG3nKa+OP+1m6i3N9tbkiCW
	 53Yh6piqMOQrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0203160ACC;
	Wed, 23 Dec 2026 08:55:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 64C412F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4AA8080E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AeOvq8qx0ZPO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69AAB80A84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eQnqRNaO
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69AAB80A84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:33 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8BxQxDcV5J9gI8CxCiXm; Wed, 23 Dec 2026 09:55:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016132; bh=ZYqoEbep0cQeNUlqAJKyI//xonJPx4NQ3rR5DmvogoM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eQnqRNaORrhpBlhri2mW2AomJsLfs+i2QtM5EhGs6xFlNHjpPwGJ00zD2Unmj26G0
 25NNOwcoKS3Yh5yfdID9VvYNBBpzlYLNCRpt9xZKLKAbttXx5q/jRFSgwEVAqbZrqu
 9BK5v05fwWMoVwK78/HIf4hxHue0ONg657FtEQgz3ki8eSwyg8SAQDvO2YXJp7Ve5Z
 My4UVcV0yQDox4NUC+UkgUGw0L0tRktAxEjCMm+WZ/1Oq5yJ1gd2u4NaMgD8k4/GSH
 ZyY+YCCjtfD1TuO0BwX41thESIqgX0F0niFyKCZ61VwUShkRwKM8s7WOvw8OEbeVeo
 JwxS5hpNFD94g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ben.wolsieffer@hefring.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:31 +0100
Message-ID: <179801602254.3730859.13428976762348194126@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260603200812.3890816-2-ben.wolsieffer@hefring.com>
References: <20260603200812.3890816-2-ben.wolsieffer@hefring.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD7kyUTnPUUrGPUPnPqEp1nHFYftRehnCAXDw1wqV1E+VuKVVcccyUL+mkQZ0TwANA7+gh36qCqP1ZDqhholowK7I2sOJjrCb+wOtEBjP/gdKlRefQxp
 r6U0mdlzqxXB1dYF37dNDnXcLOj8kCE6DmU720ddCxC8dRou0L8CHwirCcuR5UyOsb3CUQlWIBVBqdAhi47eXvXE4kb4zOm1j3Vo0Gac5NueIA4aOcmQctrg
 Mi6v3pitN7n1Hxp30VH6AY/oX3uxMyydg4FMK4SQb4A=
Subject: Re: [Buildroot] [PATCH] package/go: disable on ARM Thumb targets
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

> +	depends on (BR2_arm && BR2_ARM_CPU_HAS_ARM && BR2_TOOLCHAIN_SUPPORTS_PIE) \
> +		|| BR2_aarch64 || BR2_i386 || BR2_x86_64 || BR2_powerpc64le \

I rebased the hunk after 71d3ffd372 and tested olddefconfig on Cortex-M7
with BR2_BINFMT_FDPIC=y and BR2_SHARED_LIBS=y. On master, PIE and both
Go support symbols were enabled. With this change, host Go stayed
available and target Go was disabled. I also checked Cortex-A9 with
Thumb-2 selected. Target Go stayed enabled there, as the CPU supports
ARM instructions too.

> Go does not support ARM Thumb/Thumb2, so fails to build when targeting
> ARMv7-M. Disable target support for Thumb-only architectures, allowing

Could you say "Thumb-only" in the subject and mention the FDPIC
configuration in the commit log? The default static Cortex-M7
configuration already hides target Go due to the PIE dependency.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
