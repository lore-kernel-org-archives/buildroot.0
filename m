Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00782606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rj39zrgM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NrC3WKQD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D253960B45;
	Wed, 23 Dec 2026 14:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WA9TMlQvIBWX; Wed, 23 Dec 2026 14:10:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2602060B31
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035032;
	b=j+1syAO5ynD+x8rEpaBm3fb5ubIK/vJYnodTuId3BoE8O2zAW1d393YuqX7K66ga4vEG
	 9v6RYU9lVWWQtx6kXYTmmTGPkb9hrcPU1b44jrUy9StoUVxRcQ80o5K+Rtn6qkp4Or1op
	 2CUV43bjxxskw0TF0X93tJRpwyoXAXe2QPdLaQ1CXbnPVGVTHBAMDhxBA3frlbXJt7hCK
	 82doRGKRX1xPfpV9O+o28bP6ps3+T1Yxtnnha4ARe5QapPEDBkI9kL4vLTFdYzUKO1LkJ
	 xMmXMskO401q3tv0TbH3GtckmUwn4fdM4Dg9ZTJIh0iLn9PQqd+PM5/LlyDP5IR6Riw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zpwerIZu1fmRmTptGjsRdWXtYNDbJfVj9g3bZ/fgLXA=;
	b=iMS9ENPTRGxkPHWxzm88i4gOAGTmpzrT6k883z+BinFQDsY5ZmCpuMGhmgi4f5xDTp2s
	 3SiYb2JG8mlhuMzyvxK5zLUNR3U5Udx9Vstc/vjGDNtMqhSszkRwB+5b/z4Dw6hguM9BJ
	 0+bYbPnV/tsSjWNn4+2RKaeG0X5C9YdBrgsx3Pd0/IO9ouKQmy7MwBJ+MQxJUoU+JYkRF
	 H4hHILIB9t9+UTq4j382K5fiHAdBXffoX5Ndn9kk/y02LQRratfKK5+hncHiY2cmTaAcv
	 IJi5pZ3ETWtyCE4D4lNGkW0TFXlT33L4WeCIHhy0u5t6GLEwgs4DvfLbmgOwud9U/fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035032;
	bh=zpwerIZu1fmRmTptGjsRdWXtYNDbJfVj9g3bZ/fgLXA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rj39zrgMOZwfMU9895PXV5817BEreF51a9pZmmpUN6xhaqRrUiQ+Y+Kdvg1Rxx4UA
	 +/W1Sx/YNo27xYgloS4YDSqNWOPk7wpsgPwUt5h/7WTt4rFdywQopXdNjqBHuqBF/+
	 IyLKCcJJGPp+wbNhTqSMionMPb6IrPIelXAbRgSuEqqcDKimZz8QltKwj/SGorkp2q
	 JcfyJB3hBGkUoDlF12W5bETcp9A8mMLaU0zNahaK7IZrIkQq1DTO4RylPeafctJOf9
	 J+4DzXv79H2A4CiWKKmUe1R6ELvJR8ohVZ1OtoCHFG7NhpJFbB/Ahm61OekLtuUksA
	 syW5OXuKwv8iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2602060B31;
	Wed, 23 Dec 2026 14:10:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6956BD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5ADBB403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kk2SbsYTUjZS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 70F2F40198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NrC3WKQD
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 70F2F40198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2wxWk5jV5J9gN2wxGkMm; Wed, 23 Dec 2026 15:10:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035027; bh=lQpvuKbSU4IQoqI/OSPAaIrvhpQ/NAPW3mnPlXWkZgk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NrC3WKQDiaJbTnoc3eDW+n9Yg73dHlahFpcgQuKjSb6M+qxx+OkjJBvbu0EkBHB6J
 11OGwGmSGYcsRvGXHtZThsIeGsMnEr3wf3AcEN3D8tsTXJ8tCf+am/0CxvfX7V8c9U
 +QrFoSPaP1tD3iKYlTnBolM+gHTtzT+cujof0720LShU7771CuSNy7zcs2gGR0kVx/
 lig0ZRpcOj3NvEnG1blfon+iAi8iEAVeLSFovNNMjTof/SqrpJ40OQ5hzLfd9M5Iwx
 MiMq8IC4sTM21kvmrUUepR4vhk5tfm0Bya5O4DsHGfnyyAPjFVPuzN6bHf+0ccMalS
 XUU5+dmDr+JqA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:10:26 +0100
Message-ID: <20261223141026.3536362-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260901071121.834356-2-rhidian.dewit@openpixelsystems.org>
References: <20260901071121.834356-1-rhidian.dewit@openpixelsystems.org>
 <20260901071121.834356-2-rhidian.dewit@openpixelsystems.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPGVD9M5s5dDTFst0JgbBPDyvWhqoN6WpRTm/yAqohMCsEnnuLVhrF/x6jKI05p7EIS0RZUWuN4uwdgnFga3xI5hy0/nu8ncEDXYXbgjmIwEe3mgibNa
 RMoVjkbFtjdNfc46mVpQIo+c+zBn5lg/ARdT8PoP2vFWMT/bR5Dho/dAKoXiVndNhvXzt+5G2W+IPEpET7UdElVMT25mCIpoTPu4UmJWnmj6U4B68LN4eHVt
 ttb/IVH69X6aGyvRc3MtJbwTT8oiIhxnbPG6lmEi15E=
Subject: Re: [Buildroot] [PATCH] Avoid double-free on x86-64 systems with no
 cmdline set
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

Hi Rhidian,

> +Subject: [PATCH] Duplicate efi slot bootname to avoid double free

On master 19df2a53bd, make rauc-patch fails on both
src/bootloaders/efi.c and test/bootchooser.c in RAUC 1.15.2. Could you
check the current release and rebase if the original issue still
reproduces?

> Signed-off-by: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>

Please prefix the outer subject with package/rauc: and describe the
reproducer and affected version in the Buildroot commit message.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
