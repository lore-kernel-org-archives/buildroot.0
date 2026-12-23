Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150B7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aFd1D8ys;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lfDScjuB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9A4840C6A;
	Wed, 23 Dec 2026 22:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NX2TnuJG0JIx; Wed, 23 Dec 2026 22:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0470240C85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066776;
	b=rlnj7awmA+F7YBswaMfH9fPxkl2XQaLP2jxCoxxnJm1zbMx+KxUwGDZxDjD6SB2nMQK/
	 LZkUbXz4T9UFLX5sfJjkDLrl+tgtUiwKbBqt8FcRSIyoaeR9D7zuiXTMLuX92WPVg8QTx
	 y5ciiqKOEp1f+/tstdDu43lSjq1h2WmA5b5X9ZAFb+A6W32B8xMUiscxPboDHrD4J6Wa9
	 vlFw2BLYhZxMKBjakTI9GCgaDToqF/70FGIaPSEXGpRaZPvEaTBPtJh9jdNkdElHfLMlw
	 YymvQ/s0dS1r3at747NEQJFdZrvZahsPaXIFMVlFbyeu1CaKwxdSB5drZssqsxLumhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=LDgAkSsFwUZPpvRHj1Oy8Kxdk3jHzP/m83cLjvstmMw=;
	b=PrwNhegvGkE7GQJ/PLRYCDB3Sjxi3FP5aCfCe5Ovz5OcfXXJV/cWkKcaNGgttSN0xvrO
	 IRKmxEuChE4ABsAFo82Lbn0WcFG0zlm5dG9rZNszmk6l2h7lp9tn7+MedusHz6OODV2hY
	 cbJLOHzYhRcUHSseOvCjcV3jzXTFDlHRZbC8chVQMBcwnmoB3dicHnTn6L9vSGnbo2qv0
	 JXXmT/f//SfRLco1i70snypeXfhSBmU8BL4KQ1GhXSIebcYcPErO+Hn6QoxfjI2tq/rWF
	 7b0Ox9572J+VFDzb6Bi9BWqdRnrEHfBjdYZ17kRG1lsD5rk4VftbrrXIudI+z6Ms/Aw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066776;
	bh=LDgAkSsFwUZPpvRHj1Oy8Kxdk3jHzP/m83cLjvstmMw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aFd1D8ysxrP+NKkPHevDpymyi4rYq1GpmZwlqG972Q9YNTJjej8r/uzOeAPGUn4yw
	 kBZfKgaE+QSEV8PrtvfGGkwJbmgYqclHfsURwMFbCWSPcOIdSf+tEGEXGDnogvfV1K
	 ras/VTS+RONVW8lNTYFVCLo5uVuWx4WrpXbB37B/av3OB2veUL95jIAuH2schn1LOE
	 CB688G0yPBSLjhdOiR/Af8X5mzUUvaEf5D4eQkUjBqldtNqw0c33Udx0wyTGZiq2QU
	 PxB60hH/8cc4BZjjld4Aq3LTFW1IfEbkb8IYwi0+lnTM7Pa80lnda3+0wEbmdf5sBb
	 Z0qlJGZnVzseQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0470240C85;
	Wed, 23 Dec 2026 22:59:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 02CDE2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8B9980E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 952utyYzzTnt for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F1CE381094
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lfDScjuB
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F1CE381094
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:29 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIsxSi6gFSE1gVItxPwpq; Wed, 23 Dec 2026 23:59:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066768; bh=94SxkthSXEJMGD0FQmbZaHa8jYGup8vW8lF/xm8HMAo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lfDScjuBQI2jNIlAT7z8yaeV9KR5fL7wmxb+pt3PifLDsZ/312z9QgLpNJqqZNRkg
 jcnpXcwOhuPzuCkOnP7tODUh2J+oHoSi5idWpd7TJm9UnA5szLk1pxPdLvqRyUyvnQ
 nZD4ehTRtg2ZuT/AO2DEVjzziIU3ygAVAbtujbP2SPe+mZYnOmoBx7E38Uh9fPwsj7
 uRSGRKdNsaoB/ilvRF4XbmGXoVfHxx4yPdDjl4rGC/thaVRRjgGajOitEsyOAPUuX3
 JQRGmQhu0tkywq71Ukrd8DeyqVLaKkQONt41ahmC09yfV899O9ylVyKpmoQOtyOHzH
 X+sCMAUMbPDPw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250610122924.431830-5-roykollensvendsen@gmail.com>
References: <20250610122924.431830-1-roykollensvendsen@gmail.com>
 <20250610122924.431830-5-roykollensvendsen@gmail.com>
Message-ID: <179806676796.962175.10960205851602066300@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJOmI4qqvPsfPPSPxbYhd6DWl2JyV9PHCL77jRidrwOEZx82aGY9LvJKLecXF6Gg04NSqNC47ldI0GCYBv4MGcRxWL54J4NUWRPVtXPseKScvKRwiAAF
 MknD21z98wyFd/TtRCJNwGvAPQrPIi+xhsuuAEe9hDBenHzRn6lbkmxPZ0jXUXD+naTFADEHEYq2VLhdzgQRH1SBIx749OzheYJBXIV8vhjFVQ7wKS0gYQUH
 NB617TH9Wg+7NtNp3TiT1gcGDYR5WUMIXqf2xeym+/pwYSIso/jNCjwDX6xxrbU0
Subject: Re: [Buildroot] [PATCH 5/6] package/qt6/qt6sensors: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roy,

> +# Hash from: https://download.qt.io/official_releases/qt/6.9/6.9.1/submodules/qtsensors-everywhere-src-6.9.1.tar.xz.sha256

I selected qt6sensors on master 84265ac6d3. qt6sensors-source requests
qtsensors-everywhere-src-6.12.1.tar.xz and stops with 'No hash found'.
Please refresh the source and license hashes against the current Qt
release and recheck the module options.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
