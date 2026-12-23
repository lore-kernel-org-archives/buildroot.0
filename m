Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93943606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B7dSmQtT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oDUrcyaS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7015040CE1;
	Wed, 23 Dec 2026 23:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CbEVfdxQYHei; Wed, 23 Dec 2026 23:00:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82C9A40CCE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066825;
	b=Qnvz9P2iEBs/XV9PpjfGdgJEqzN6MKJZR1oIy1Mr5hnZFfXSzUEO6JSCxkRNw1T4OWcb
	 0G6tDLmbTTLNQxANZ5FmX/ZldYykntB+/3CAxwiINCJ5kFFSv/RIJSVVcv5RZVCdyMhub
	 4CltdDk+sN45XEWTEt/6mUJE7y3GOfz4kztuBtezmrW0gWwqXLO/rERM99gT45PQbhS4o
	 LDbENzRs27wKgpjjgORVI4i+5H8GQ0bxSP53YN46sRzYm2zHUQWQZWUUYl9Y8fQl2rRrl
	 AfIv4TGxyKuSTgGZOIas6hvUfog8LZrB1ds3zyQRnKFhRzH31ZWuHe3CYRl8xwrwwxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7nV8h3SOJYwopOFSfjtcUyRDl22A6o2wqs2vB+wctSg=;
	b=NNG8wvSaBQRCh63jwfZTXWbUDDExdwv59QDRvcbME7UTuh8319oWNje4Q9R2lENV3UTO
	 BFdODOSQcBH1l3otMpkYbYrXBfhP5ZLoiTBZLy3Fjrig8QvnYiMIM659s3cxwdopjK1GW
	 EBy2lobmvOL28U97ZGsd5ebkZCs0leMTxEQS4fSVSSUkrdM7zuEW4pzYIsba/ff2sJFta
	 +qjR/9Z1IbvOxLDQidWxng6sOmacYnx22ZrztgWs5x6GPQQZlw2K79zBIt7i1Ly+GoL4K
	 wuSiNI0ickgKc3Jx9ThBES2qDThWWfq+Xj5lq+vQHP7EcgrNPwwOiu6z4WvRJx88m8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066825;
	bh=7nV8h3SOJYwopOFSfjtcUyRDl22A6o2wqs2vB+wctSg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B7dSmQtTQTvvAuHDOPRAVEeIZ9Mtokfo5mqPWQjjNu8GeAzQoeBHeocY5yG4IzuVu
	 81kTCL+xs75bAOV9nNieHB2Z5ZPPRhFecqxHnhHBCv59ZZ02ZCME0zL2bp+UO+Vimu
	 uQp74c67X9jXN1gvsQN66duZf2+A2AfU76wDOKcCRf1K6uZvvazWKjaOtvbLw2Hnst
	 Wdaa3Hd8J0updW7VeOjo3BooxDpt+togLPJhYIBITm6OUuR9Ci/Mo1To9tacQXiJX+
	 /b9ZMHEqiZtO3f+Q29MNm8XvLePwYxjQB1g+zuEURCFGM77tkjVoZwq/WofV1jtM3s
	 jb5jec2dIhPlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82C9A40CCE;
	Wed, 23 Dec 2026 23:00:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30CF72A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 16BF5608E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q4zHsFeCLoDR for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B4155606F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oDUrcyaS
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B4155606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJhxSiXWFSE1gVJixPx6Z; Thu, 24 Dec 2026 00:00:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066818; bh=bucspxWQfQS3TmhIg0cvhecqHwBFWXFgwq3rnA5BBkM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=oDUrcyaSxEROB6urx8HJ9umMEBRr+UALgNEHxKg9e9Yl8jTApw5V+Ua92YnA4t+SH
 ccsIz2LWY7KeDX+3DVC9+mcnNr5QkJYapGOClrklFgxLrWVerbdjSQ4wrytKBoGsMg
 nzGke95jem0lJC3L9yQ0KhO/r4N64cMNks1z7tDxJZmL3Zf9dUkq8o9qdY27VCVDCR
 xjgvQwrthIdklhU3WuCZfgmLcU42E4J90Ee8LSSxC/KbybjBU1g0fOW9ut7rCNJ/hN
 xxHITfFCRKWNq05h6JqKRUbdgdL0T+2B7smhVQG+KWu+1JgF7ySrPJyygXPikyBkGv
 iA+WUrLjOzFcw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bartosz Bilas <b.bilas@grinn-global.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250728130118.18606-5-b.bilas@grinn-global.com>
References: <20250728130118.18606-1-b.bilas@grinn-global.com>
 <20250728130118.18606-5-b.bilas@grinn-global.com>
Message-ID: <179806681878.1224430.16157650328980474030@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHuoxwaezLALEW+E/3fjFUyhRvEhzP4k6gmnjGz6U9JM7lkleyAyM7g0ktoke7NrB1AhKU9xbMiiD6MIOsvbyse/2rzRb3VjKMLhJOK1QCjlWBNVllko
 uvU+jjg+2Fz1eOr0Vasm066tAWw3q+Ihw6L2kg2+jC0VrwAtp+nDsXTNC0LoiHdgfIj7lEi3+KuskIB4JSJrgd7AlCXuojgqu/LgnJ0Rw9DE4I6dhhOla1cF
 cOieDqNpg6gBqHS70y7wulrgNoV10dUVw80RJlF5vs4=
Subject: Re: [Buildroot] [PATCH 5/6] package/python-rich-click: new package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bartosz,

> +	select BR2_PACKAGE_PYTHON_IMPORTLIB_METADATA # runtime

I built rich-click 1.8.9 with Python 3.15. Its PKG-INFO requires
importlib-metadata only for python_version < 3.8. The installed
rich_click/cli.py imports metadata from importlib first and only uses
the backport on ImportError. Please drop this select. That would also
let you omit 4/6 unless there is another consumer. There is a parallel
submission for 1.9.7 (https://patchwork.buildroot.org/patch/277/). Could
you coordinate with Flaviu so we only have one version to merge?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
