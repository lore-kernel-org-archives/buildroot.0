Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A72606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FIpdj1po;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jLwDjNle
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F19B46087B;
	Tue, 22 Dec 2026 17:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RiMaxHWlGRul; Tue, 22 Dec 2026 17:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D445608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960849;
	b=XrMBJd891MuzolwQEZ0V2q6WRs9xoP9aSXZrEkXRTHROndomGT2tuPIFMt+05in1OanA
	 k5KUX1O9DknjTTqDEb0YyHYxNb5kCkUq71CYOnT4w05WJlMEbwr3wd80naV+mOwx7+ub5
	 66Pf54wTPS10e6EbxuCEoYJ9qePVycSuuMuSYiwk7mAfIcZVAD6hT36Kw3mgi6vy9556Q
	 GdgzkWq9pgbapnCVTr/oPd1xwa2xT4lJ06JaqTcvwQtL0GX7bMagGHAmTGJB53T+vJWTK
	 6P+xmXOSbCTOU//qFPLLw3SMj/DDTQNMtu8WXHaQIV5DjPAsZP/hOogmN7u5q0dDV0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=K7zqWmViR+kXlW36TOU/SGVyO+6g/izWCKhj3dCoc/E=;
	b=L++2PcybT4UxhgkK73qv89x8RDnOrwgaH2BDLMnMcUnKVpyWqOwjy4xck4cziScr2AVb
	 +MOByEKXIW7m0Wi8Hwxasj0OGrlgbKaKXMlhKt55TCdshooJyF2Lb/iOA+J3q/PnTrb0v
	 l5kHggmpWS51mTzAi/5ryqCG9258hcC49aGJeD1Egw7ohsyuh+oUW2Xj1pP87Gf7jPjra
	 kLHLbCw+3asAPYtA59ndue7WJ3nfvkkJgFgxtg3gqY9bEEpYAgJLe6yeEHW+KYg5C3wmT
	 611bTlpcRsex5vb5arJvF8/Gtj64ZVBYKnHn7P9iWlqlaolslA+ulxYItGOFToafWeg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jLwDjNle;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797960849;
	bh=K7zqWmViR+kXlW36TOU/SGVyO+6g/izWCKhj3dCoc/E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FIpdj1poexHEBkNF60j8nkEMjCGdoLtQGhF6zKWZxDpOaAXsY37zscLpepO/rAsvf
	 v5ffH7FO+weqeI5Jr0fG2ITZgA8Prnng1MDgqdUYW1wAX1vwUzobNdDVtkoRpW/lDe
	 3vCl+j+Gw0OzGJOKBPuj7ldyjeLtsnnx8YPdOwXKxYXnODzU1Ou3IHWExXRPw9MAOP
	 kYRAOeJKhprJcM7/Qzn2L4H9qko88Sffso9noj8u1bGAJ4MlQiRqU6gP0EI82qv7+b
	 coRr4tMG3T0mhZIgWytyoVv0uTQZp1R3sU087xtcvuMlzYRhiBHt2AIDB7Xz9hyRkv
	 dxeHjk6ziTc1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D445608D2;
	Tue, 22 Dec 2026 17:34:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 61A8AF3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:34:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 474B0608D2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:34:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F2eYluOfQpsA for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:34:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57AC96087B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=jLwDjNle
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 57AC96087B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:34:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3kPxQClgW4Wdg3kQxeCdM; Tue, 22 Dec 2026 18:34:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797960842; bh=6+EtbcjUPg+UnaPviziId/oWRW0CpOmeRbKQrOTOa1U=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jLwDjNle0hWCnBpCXnzOvmozZtZC7RyTOWdTU6sRlpmOVwSfwXFJxGSzkfpbJjLGn
 Zw9m7y2XsI1VCyXocn0Z9E1TV9+sbXGOKHesxtCDrKlDLB+PD9gtQ2NuZzxJbzLnVH
 tj6K+GAyakXpGUcCOdTjJHVoL+dbxJ+3ItQEMda+SjT/wNtRf0hc/6NQO6tj7Y7UlK
 zZ7UcSJLamoRStphjwMon3LXYWkGkO2VW+ZQUUoiMjuh4blqZt7n03bVGhxy+y/FgC
 EqFcNDcD0rDupTOYtiAsj8J9H2QqtsIt/oYfFKuCQ9zBmUA7AUYxk2+KKmy3ESfn9h
 CKbFIL1jo9HAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 18:34:01 +0100
Message-ID: <179796083024.785364.8010967747370298705@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEFzR0e85iTAjr69suIIZANj1fuMsoZuEGuIIACc5alJL4WqvlbYkWEVGCrc5/7I5am0YWHzZFUp3Qp+OSyHE6gkfTjgtyrBqsapd6go0MbiE6McXP58
 l4HumM5PG3YERD+WF/mEIHZia/CE5Vse1U1BiR/5lX95Z8tPfMEW4IXDiJcQVQ/pfCBvnEQdCSHVYRARfMCTErbQVhM64H1DlWNrdp2XTsd+vXtSO7l7QAXf
 +slGvPxsRGynMoG0Tjq8YJwMu1LDyU3dBeTR3omPnSM=
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Janne,

Thanks for taking over maintenance of Ne10.

> First maintenance release version is v1.2.1-br1, ie. "br1" is added
> to original version string.

For the next revision, how about "package/ne10: reintroduce ne10 using a
maintained fork" as the subject? Please mention what the fork fixes and
add a short revision history below the --- separator.

>  DEVELOPERS             |  3 +++
>  package/ne10/Config.in | 22 ++++++++++++++++++
>  package/ne10/ne10.hash |  3 +++
>  package/ne10/ne10.mk   | 51 ++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 79 insertions(+)

Could you restore the source line for package/ne10/Config.in in
package/Config.in between mtdev and neardal, and remove the
BR2_PACKAGE_NE10 entry from Config.in.legacy?
Of course this well be another patch, the 01 in the V2 upcoming patchset
you're going to send, while the 02 will be this ne10 patch.

On master (b13b064aaa), setting BR2_PACKAGE_NE10=y still enables
BR2_LEGACY because the definition from aff7a562fd is the only one
Kconfig sees.

> +X1config BR2_PACKAGE_NE10_ARCH_SUPPORTS

After restoring the source line, I hit a syntax error here. Please drop
the leading X1.

With those three fixes, ne10 1.2.1-br1 built successfully with the
Bootlin AArch64 glibc toolchain.

> +	cp -dpf $(@D)/modules/libNE10*.so* $(STAGING_DIR)/usr/lib/

> +	cp -dpf $(@D)/modules/libNE10*.so* $(TARGET_DIR)/usr/lib/

These globs also installed libNE10_test.so and libNE10_test.so.10 with
NE10_BUILD_UNIT_TEST=OFF. Could you use libNE10.so* in both places? I
verified in a clean build that this keeps the test library out of
staging and target.

Best regards
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
