Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A4C606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SpwhRFY3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YHWY9CK6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6507240B49;
	Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g78O7vJDQfJD; Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A3F540B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024227;
	b=RiGHGev/PzxIknHpHiZFv8FpV5pCVF+WLmalE/FHKfZwJBBVStdHv+fJwtWn4yn8YUO0
	 6/Dg5p7F+knLDrA+hhwh4dzNvJXy8xHwJzBow943IRYwGdgncCTr6MWMPsU9Nx97jpMpe
	 PlQlv2Mq7ndXRt5SWPK6zHEE7glhsJExc7+PVFNXwEGTw7NiJ6w45kujXaM2DrkVU0VLy
	 01KnwXngnU3Qyqcyi3/SGE4fVDwgWkOUr5Np/RIXCAZIwHcA2s/hYvn+b2VtGU34wHmer
	 KNX/ewF6SB++FoDCzod5K45DMa+EkV7fVUSLpUg2L4EyZdUD04FbqH5VyOACVHinXyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pFAEcPFdFAWFq/isCSAdyVSnJH4ULqI1MP6NamwrSHI=;
	b=ikq3EJ+lMX8oJfJx39DlsRuPRGE5wD3XbX1Kw7/7qwBM3UnL3K8kRovTdPYwkGilq+bI
	 IduSBBkFSy5378QrnhnMc0LCmIe+aC76sFFavmt1rjCYFtxk6SpyII6xZL2Jz+QHnVBG+
	 kyakNV6bAmgXbbPi6p1ZMfEVcAA/vMnOq/6UBNCunYdl9aU2nNW95KOchsfdblOkD863r
	 d0ecYkc1x3PwBTEW28U9DqpD0g/JZ0tr7Zn7KGrAp+ftg8WbF0o2G/hCqdSFfBudz+klc
	 wPUaXbhsN6COLW8WfN1UveqaHQCdg5S0pXuqmANrSZbdrGahQCcSxZ5d6YZbgcNHNXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024227;
	bh=pFAEcPFdFAWFq/isCSAdyVSnJH4ULqI1MP6NamwrSHI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SpwhRFY3vs+fSuFh1VjEg56tNtN6R3UaANGyPBK7SPKaXyqyuYl5gU67dWLG1quV7
	 oPdChPL/YQ2IZ8w/w0Raew60Dti6+bQ/7Ymu6iviL+hSsC0/oAd9YyxQDM3BtBhIZ7
	 Qzxc/0yEcak8snuS9IYyB2y2EGtwJl/AXS7oXn8GFCIfUo6rnQSJ+DKcfFa8qPyJ7Z
	 jxCpdOWuvqGNTzZFyF2gC92Fy4PhkFNw3C/pUuyui4bmkU9i7vj8+bWFWlhnbXYSWv
	 OmTXr/ibZTAyrc1zyNw4fxH8S6EF5Lw8buz7RuCilLkI5ZZ4/87sgyKvvI//EweIx7
	 jqpfxFqp/AbAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A3F540B38;
	Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F1C572A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D799D401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qp2Fe8gU4DYe for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D041540120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YHWY9CK6
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D041540120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:23 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEfxTVHoV5J9gKEfxEZnL; Wed, 23 Dec 2026 12:10:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024221; bh=c+rBRHGoAcfzQX+NgssnfsAJGwNmbRXz3RY7rErzLYQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YHWY9CK6nZZ97yY6itIHvIIMRrZRTljLMMw0wGug1Wo7X35L4ZHNP93KRS/KgC+qC
 LYDpK1OPv+jnk4XHQARe+o+47vbfqhn2tjcr5ifXFM04VuLSS3iHDq+Il+3L6Wk3Pt
 9aqFTXrASf1QIoy6lK8pL5XXtCye94i2uAt5QmgD6hxk9e+qjXxJeUO06YMw+KAKsX
 EaoyFGS8mPTxfoztavK/cjao4uketZRaisAEUUNOxyFq3b/DyfJcka7To2O50U0E0r
 kOtU6IQOrTrnF6soeHlxZg2Km25jWCv5rTn1GnD5LuDbCrMMVWQGcH3QyeCRQgwxsB
 OaKZnBXgezorw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:21 +0100
Message-ID: <20261223111021.1764553-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-8-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-8-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLBJgHLkBUCQmmwvyGh/TrjX5vKPQywV4z39QWqFQvMdY+iSGdeMm8tPngGs0VzC5k9okI8s8fAMWk5i12PigUv28tZ9mdzLDLLOQLWIjHo4/FCddHEJ
 AkCLLcHkp5zu+Rby6FtsG+k711iCPd46h5TJoQdVgBd4jEjp7rniCR0hfQ9O7QNaauANtEgLfOA0QF+YWgg8ehvm1e4a/fX9xFzS7LRwOCTfZSVXpCkpkIpN
 KwO5d+LvmIRF9tp4eH7MvXCA/J/mxDvhBBQdx4LwoP/fRx0lemggD04FMmaMdeih956Yx0ydzWtc/Vsksuv7Zg==
Subject: Re: [Buildroot] [RFC PATCH 07/14] package/mupdf: add
 vulnerabilities details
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +MUPDF_CVE-2024-24258_DETAIL = Fix is in libfreeglut, but CVE applied to mupdf 1.23.9
> +MUPDF_CVE-2024-24259_STATUS = not-affected-vulnerable-code-not-present
> +MUPDF_CVE-2024-24259_DETAIL = Fix is in libfreeglut, but CVE applied to mupdf 1.23.9

Both entries appear in mupdf-show-info, but we lose the part of the old
comment explaining which libfreeglut version Buildroot ships. Could you
retain the > 3.4.0 version context for both entries so someone updating
the dependency can see the basis for the status?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
