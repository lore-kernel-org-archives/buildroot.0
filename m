Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A8D606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WMlh017w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=egIXvvkX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 814C780E9B;
	Tue, 22 Dec 2026 18:54:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gvIW6bb_WWs9; Tue, 22 Dec 2026 18:54:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7C7980F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965656;
	b=ASz20MVNpL4NuPb1pBh8w/5rWuUATsdrE8PZ3t9NQtkFd8ONpNwOyNpBLoDCmCeSfaBQ
	 tnzL91hYXazgKj+8WbnrvucgZn40g58H95NWh2LSMyitp1EltRGni9UaREL/9aXrZWPhO
	 GAUwBnTRk2YAi3LV9QwXt9JgK/649A1ZDCMfXNW7/5tT8TOjPLte5V6YDqn96/2pJ543P
	 dfz+ivju0Wyx+VU5cFlwElZ5ROWmWp2KX47f4O7FcwM+ifGvu+ZCiQppuHeJ/+YGd8hFu
	 He+TI0bw9Ce0GkykB+4aNItpYEqmQiUdf7ttb3WB98uBEXbXQAZ9l0S0Rl6AD4KuFow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZxYj4Ucd08CKN58p0GHayTh9f3/QW6wsIkk8UjThCko=;
	b=gS/1gMgY6+eM24d1zZ+TP0+48i+dghlew/E4zZWGcNiGMdTTX/pvgvTrJpsFCtiiM6DC
	 lad4RIpEl2paJw9TslE2Jsbbkh01SNTDv7RuqkP0hAPSg6y5eA0UPabpMDKMoOtK+6UOZ
	 PdXcD2JsKeYsLasy212LY6GNag5ALcn09+Mki940xG/UX+Gs3fSjTdSwMAZX21+eClTDe
	 jPjydQedNwnkc26WdBZpylqmolnIr2yb5O+EA8OtsOmpeb6mRCuqkIHM08+czd7jFXUGD
	 M17feLhGxe21e3rLlD8Wg9HClcX0ZfueZWJnXJBKdpSrzsgnAHO+fDK94v696TIdrMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=egIXvvkX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965656;
	bh=ZxYj4Ucd08CKN58p0GHayTh9f3/QW6wsIkk8UjThCko=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WMlh017whe98eQyN+KevsEkam4gNbwNXNG0kPXFXXFKCsDtvkxFvN0oRtTWLYYNKo
	 n/vgqcB5lLJVOfP0zYT5eBzPpuxmMO+LIM/g3zFQQfmYdvESrjIf8rw6uauqSbsUra
	 vtJ1PcL9w93OEBjRjAsub5WIOOzPDiLypWuwrSjBbVXHPZcn6W+b8FLeghAzrOOevt
	 6amPtDdV0IZEUoFzKRohABQPhUn18BXQxs+3zX/kRnaDiDWngPDpbpg86DMV5Ior5w
	 6OzpPQzVfWLQVAgMMKHhXtBBXNRXVI9HDLMIPT78Mt+L1yj1lIiPkDQCvCCBvl/1mh
	 lvmXS/TSXBhwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7C7980F28;
	Tue, 22 Dec 2026 18:54:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 89F7D352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8776E80E9B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7g4dt45MWkx5 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0DF8280F1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=egIXvvkX
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0DF8280F1C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4zvxAeQe83fQg4zvxTaha; Tue, 22 Dec 2026 19:54:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965647; bh=Ry1Ub42IJWcM4BIYHI4hYmK391mZRQK7gT+IOC7T7nk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=egIXvvkXBvD520w1W8f+FwMTt+V6pdPimY5MgFcYz1GyzrV0EGHwEAEPIM1/JUsTJ
 a9hqDWW4t9aDMO8aWYvf6WN4YegqJiva95WVGZnWPFie9zglSczAftkcGJBR3mwNH8
 Lux5CfibXgYdscSRVWNZSunSNCM9P6eKubMzOdnfpgycVF/J5QYpvobuafPZPI46TM
 8jxaLC5/PJj1W1qel2O2Iw95Urs3illE22midbrarua8fIrQDcjnyW/PIwOAgMlLwH
 c/V/9EQUiOHRCJ+wadTAzGBynrNGzBSQSEV73PMJy9oBiuzONCtKOeGyIyRGRxLvzC
 oFaq2uozpGgKw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: wbx@openadk.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:06 +0100
Message-ID: <179796563062.3605261.12358995498955089706@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aYM4eqS91bacIELq@waldemar-brodkorb.de>
References: <aYM4eqS91bacIELq@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH4sIyT8IidcOUWtLAfMUInSqYIFzCfTgC+iIS84hQ0fI8OV4KsvdJr6FvDZ3oNI7xRpINSMm1ZlcApd5gqMExK5hBlk5Hrt8KGXrehhwOxI8G4bCaIF
 Ee9M4fMevl0cTdhMxpicvQHX2zHycCkC9raTEG/95A7+p9zCtJ8wnhHoox6GMPRRoKtr7IkKptPe7gjayIKp260ipBUCHIDkZxBOy5OS6cPwDpOguxDzmEOr
 SzIax0lCkXjJ/Kma9EP+ZA==
Subject: Re: [Buildroot] [PATCH v3 2/5] package/cbindgen: new host package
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TRACKER_ID,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

> +sha256  61db56782dad6fbf1972ddbe13907bf57ef571dc4c10759eafcba11d49970840  0.29.0.tar.gz

After merging the DEVELOPERS change, I ran make host-cbindgen-source on
master. After Cargo vendoring the SHA-256 was

fa06ad8497297629bacb884b5b67c3c4ea251945b7e0aa99f85e35810836936f

so the hash check failed. Please regenerate the hash with the current
infrastructure.

> +CBINDGEN_SOURCE = $(CBINDGEN_VERSION).tar.gz
> +CBINDGEN_SITE = https://github.com/mozilla/cbindgen/archive/refs/tags

Could you use the github helper and let the Cargo infrastructure name
the archive? That would include both the package name and the vendoring
format version in the filename.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
