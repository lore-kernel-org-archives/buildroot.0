Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ECB606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IrpNmjMI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jo/ncJVN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A575F60B29;
	Wed, 23 Dec 2026 14:11:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Er9zboZfWWdX; Wed, 23 Dec 2026 14:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B993560B25
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035075;
	b=A+eVfqRHjjI+R/2raUe86FwbTa3mfpB31o3MSqp9geXhjVLwHUFi7oHzex/1HqLIw4cU
	 jTwO3khP64tRPwdYkFr3JK21z0gfa0UKDknwcf8zlnhXIGJoSvKAd0rQbB5TLJn6EioWC
	 mfII6jBA6PzvnGerYvAHiKn1tLo1ZVxRrSbh1IovUEV8CD815YCyxcwEyQ1q7eUxpmtV5
	 RdBCZNcCf6/1BKRMV5p11n3gc7VIloQyRqHSeCqf4wL5vKJH5o1RbxqFBByPBO3LSml3H
	 X5ZGRLD6L38UYDzjY3/oxgRzl3tYM8Os/PYqCKq/tasHm8XY8Rq69wIYzaBYGoExZJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qpApieL6ZFCmiqDdZPohM7WdOVZTa9KwghrpgI/DDMo=;
	b=MrUIxSjpJ37A5xIJzJd5gLPuRsidvYnDLUmzwZgOtl1uYudaCfiHehEpgnB7HEOt/g9K
	 PYbMhxzVsfBokCjS58bFdi6PX1/JGZNEOup9U1CvymG8G+sRJpE854qQmGFCQpv5GzKTz
	 Aq9XFBG0D4gEjaL33BqHEP6ZzXL711eXoTjN/cDk3fUHSDXNdflB/NwLzMXrhHbY5xXsa
	 dJ1uTukJ5CjrtqpHrYBIyU3vVIGhOJhMt7RSB5U/i0UYoajfP5Gi+vLKa/5rRWFwdOTow
	 0uLkSupo3lMBSQQaiK5xMdtVuMIOA6rFn2bF6Y2BBxX6XZa81FDCGu+XmXb5u/sutEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035075;
	bh=qpApieL6ZFCmiqDdZPohM7WdOVZTa9KwghrpgI/DDMo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IrpNmjMIeKMQV7JkSGy/ghfo0szdZE2aeQHF44jvNnmf45XEs6rtmCsQl7a3VOL/o
	 gGBOrjdinaDdHebyuAngBt5sNKtZ6HupQCV+UIwMacvWCDAQ5ZBuyduzLolC+QeLop
	 AsQ1fVUL2N7ZXyhX4OBs3sOBTGl+utvX6SMymAEueVTyCd3g3FLRHs3oMsTUblwq2S
	 Y/ceSC33/hFlpX/SZ4rweFrkVtDGmBXk7JlHIfCogCR9uBVLl9wS96/K3a/ZHN6EZg
	 lbG4RFLQBHedRo+UYWToO0R0A8lY8Tj0/yQfEAvVFygB4eKZBokAWzZo5r18p5+JlU
	 OdU87FZpcrHjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B993560B25;
	Wed, 23 Dec 2026 14:11:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AB31330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4CB84403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MuygW9Zy6KUS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7355D403D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Jo/ncJVN
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7355D403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3exWkuZV5J9gN3exGktI; Wed, 23 Dec 2026 15:11:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035071; bh=KKsDDStrWYbM2Yq/dl034fKOZCNG4uqkZsFACqnDqVY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Jo/ncJVNqgPk0lpQYbxnHbEKApHMk0+u7L7g7S+KkSTRw/NFN5JgEfAtQ9AY2+37X
 EYtX+cCf3dE2wnfUIcG2STIQmRBrXbUGsPZjRqtktvSBL/0jG28svataPON7rqR29M
 w7kzi56QLsdr4t0llUayonNfCNC5YRqUW5Y5tY1yK/2trtuqVc7p/PZHXDCQ1w0sP8
 sShGl4BWka+3sHZlotYbtYrbpkZPtdYnf6CGXtOI6e4MboWSmq2QVkDtY1J4CWo2lR
 R9d2SoA7wl+D4w0S2D3oRcXKQd0M+EKdojW4pEj1MV+ejiFuoiYvVfFJBrwWsjekDA
 jV5c3WCsVW3Bw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, eric.le.bihan.dev@free.fr,
 fontaine.fabrice@gmail.com, guillaume.chaye@zeetim.com, ju.o@free.fr,
 romain.naour@smile.fr, thomas.petazzoni@bootlin.com
Date: Wed, 23 Dec 2026 15:11:10 +0100
Message-ID: <20261223141110.3536875-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260918225713.4013471-2-thomas@devoogdt.com>
References: <20260204141001.3962397-2-thomas@devoogdt.com>
 <20260918225713.4013471-1-thomas@devoogdt.com>
 <20260918225713.4013471-2-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLaonNkMdVi4f8boSOLE2U/4NOrGU4cZoDTSK6bbTKs7Fwex7N4Iz3Bm6W2L980VTZnd0vpV0w5gkA1i40i9DVWnzNc7Y1DenOqkZZBT1FoAK3vAgGz9
 2crcZR3jpIY06Za6iWVA8DEC0Z0tLST83Iept0P2O2m8KfB0SuPQmcNHjUwsFQbhC/taADJguSVTP4Ge3vNX9+/jFwStjhUuYOjhojw1DN9SdsvstvIPxwSW
 8FcXLHDJzNcsr12iTk5hRK6GNJhPHPdd8IJH19JqTkCiYZ3WxG6FLeWzXkOK68RJmIBwk81cjowG9bYZnF+atiZVjbNsn8aQitiGf+wWk/6IGX086xjF4qv1
 BxFEGufOW/MNqkcpR4Mwa8jEd9nwHYqApekyiZ0YzeFwcZ9pMu/bFJNlKTLfFj2oj+Yy7ZjR9Sl2+hb68SulPOpSqcJj3zNEi9iTY1SQWBTQADR0dpc=
Subject: Re: [Buildroot] [PATCH v8 2/2] package/cargo-c: add new package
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +CARGO_C_VERSION = 0.10.25
> +CARGO_C_SITE = $(call github,lu-zero,cargo-c,v$(CARGO_C_VERSION))

The checked-in Cargo.lock matches the SHA-256 in the commit message.
With 1/2 applied, host-cargo-c-source generated the expected archive
from the upstream sources and its SHA-256 matched too.

For this test I disabled the separate check-host-bins hook under review
after it stopped at host-rust-bin over libz.so.1. I only tested the
source and vendoring steps.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
