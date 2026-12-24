Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BE4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MqMrrRVr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WpKJGD0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FA0E40689;
	Thu, 24 Dec 2026 14:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id su2c89JU4Sq0; Thu, 24 Dec 2026 14:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 304E440A89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121059;
	b=SWRhYbOtGr/hmy6LNZgvcA90z0iefkAYQsSgwt5JS9miiqZd1Hts5auPw8ISaDgEVeHM
	 Y+CFapnHnhrLIvWhnvOezlSUBH0FshEHz3fhZJgfciCTnU59pN25LKcx1RAOY9qHs6DOw
	 i2LAxXcXDxotITsWutbfI5LKEuMPbrGVPckJ7s8Q2nLkmbeSBce5h5dLtAsU4HbKgVtPx
	 g7ajySpfusBy0B/v/0sUUURJa1IrgenFXVaOmjM/aFeUor0oK9zriRNE7Eceuwd/rTPhL
	 AvRFCU1uVuPhLURFCTAJ9oUciGZv6fMGj6Sefa42RKilPrHYOyISdBAm4AkbiobD+Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=a3Z6cTY0ai+WllaxsWJcJrWA625G4xh79LbWoY/I2zE=;
	b=FYCkxwl0fRM5qLKFQOE2b99KwBdFLrJKI3kOQCbmKEUL5nh11MJHUOqXAq+MogjdrzVu
	 tb94U755rMFYhfWLtDMiBWSi/WtnFnvT3GemDrAZlgNXhoS/4G1HzVi/e/MaLI0vJSkve
	 O8eYqCBlvdIDgOhwlrdezdCsJLhJuTU11CxiznOGot/fasyU1OddDE6kDdfM16eJHs6la
	 HNpvF/MkVJRQtVnvEQQX8pvIO6oZDJnrLVSPRbY39lDHxjX3/pqkRCt2/WyLOQZgxfRZI
	 8JUGRiM6ai+Myf2L3ybgreYbQO1RxyhwBhC+JxmKU2Mn+R93zR6TL6mYQd33SQYHzXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121059;
	bh=a3Z6cTY0ai+WllaxsWJcJrWA625G4xh79LbWoY/I2zE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MqMrrRVr8o0LpAUziRKpaX4/yIVnLHUEW4yijrUamuj6ja4Dxiql5Y2hTRhkQZpQJ
	 Rwew8Mz1thBW+epDwV1QClmmVK9T+qjL2y2ahrDIvCrbJ8ZYQaKicgoBX6anXy7GOY
	 yxk88UiQb12ZZ5UKYkYO7Fm8265bMQkSr/1RbySBnKc12LRtONfkKS4FMJn5R5F3e9
	 4xO9ZWdaNPsetNduiLXtJYOLux/Oo5YKIXhimxH/Q4YGU+KAyr4o47Ie8vuIGMKRRc
	 Z1xoHAuC6rSe5VCF1OI1OTtiM5XJf5R/zPLiDuEstje63YSASwR0azK50nvQJVVZtF
	 85WUXV9UXT3BQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 304E440A89;
	Thu, 24 Dec 2026 14:04:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 497933A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FF4160833
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbGzvhwYOj0U for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25A60606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WpKJGD0Q
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 25A60606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQSxOobdiOfWgjQSxA8V5; Thu, 24 Dec 2026 15:04:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121052; bh=1wvzrH01duSXGRzoBCiVX34OGxILu0DCLUCpc9zSLB8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WpKJGD0QybAgrsjQZ4bxuG8ZgDq/021ypL6AuNSAAKjQbjf7c1BBsCqqmhN7Zsl/j
 pF5U7PXg/eoH2IrUCGXJ92dU4xDacAoglNxyWvDor+l8cBtLovECYXyfdL/YP6a3xm
 CECRlae6rb7ANGH8ms3L7ayuN+v1PcYpFTt9My2FUQOnrPd/8HBVCvDi31+Faa5+5E
 SUDUPY5uAhu18URGIWKyXsj6XCs0Iu9cpq4wP+iZplldADXt27fTiyrx+UV/KLKV5K
 fQ7lHZo+Lkg8duHh80LcgmIWeevlUAq3cubcAF8WF3XI0aodKs/VE93IYk3iZwaHHl
 92HYu7gS8eK5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Michaelis <adam.michaelis@collins.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
References: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
Message-ID: <179812105257.3799525.8440180938762258350@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGPS3zjKiQfumx2c/W/t0uvuuS4mNxlFkQZOrghbv7Pvo/tl2UVR5H4aQDGg4lO8wBbwh0OSiacD/+4rtQ+Azb2OPAnRo135njQt4xbUknE1+Zbx4cJQ
 KHRGV6xlQv8TIUf7wYkbOyzP5VjPo3Dp5XR/jfin7uBrAyjQYJ7JEpEK8GeJJ9G+Fr+66GK50+mzhynvQ4IxoGM5LrbXnKf0PQc334oVNH1L/+VHgQG7QNEK
 gjAbl07d9wzfRsSgp9gkePmMQt27Lbh0b7gfO65M3Og=
Subject: Re: [Buildroot] [PATCH RESEND v4] linux: Install artifacts to
 staging for kmod build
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

Hi Adam,

> +			"$(@D)/scripts" "$(@D)/certs" "$(@D)/Makefile" \
> +			"$(@D)/Module.symvers" "$(@D)/.config" \

I ran this install rule on a small CONFIG_MODULES=y fixture containing a
dummy certs/signing_key.pem. It appeared verbatim under
lib/modules/test/build/certs/ in staging. An SDK distributed to
application developers could therefore include the kernel's private
signing key.

Please restrict the export to the files required for external modules
and keep signing material out of the SDK. Could you verify that a
relocated SDK builds a sample external module with CONFIG_MODULE_SIG=y
and check that the generated private key stays out of the archive? My
test covered the copy rule only.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
