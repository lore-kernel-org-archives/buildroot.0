Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BED606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EkoGDwBZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=e2iulout
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46D9B80543;
	Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0covzVm53aiB; Sat, 26 Dec 2026 20:06:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7198D8086C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315608;
	b=T2IkMY8gIICFJlF31IGI1Kcp/mo+zRJW2hFj3WvJeiaitS+2Gvhq6ZFJFTEbrEw/W+DJ
	 LE/ZQEjYeSFswIR0uNWfPld2JDjCpisOYOYAr8BpifzINk1sL1KgaUrk7ak6vg7u5wGwq
	 dlXAzjyDnVfZ5PrBAJ3SKccWg1Ax9CyX/Fi48mxG/Hm7uFIjYBzbxKs4s2o0hrvqDW54t
	 qMiSyzk3yDsC9UTLZXQCKOICn3IL4xntzsgFoYm3G9/bSFMoVwdeYXfN27AVTWSGLkx5H
	 layx89KzseMlME/t98oBc7XWb8WsoL6C75si85VGlslP8BEazkIsW5HDTpklPDTOcjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=pNK69BkVs3lJqd1fZ4vaHbaRwuluPCdMMrFt1r9zZ5NZmb3UMkw+14S9CuQ7eafuC/Az
	 zwDxjGLRiU7l1Sxm+oyBxgRFn0Tf5V7Z1qkUqDpuGoOWpkAujOsYe/siFfLWbZnhwBWXv
	 +qPbfg4LOSsbmgEyxz63goIJCEJeCAlZHmD4XzueyMF+68OQZaXFG+U4WAJZIamYDwn7o
	 Qt9w8JrtGVMAE1rH2EZppsXypZChSydYilz9HjWT2f62yGS5xbkRUL8rpowXzETjRnKWo
	 czM6/jV+9kR48cYdBizM3MWALfk/DPTpSY0G4rjw9OhtXkFBFWqpPzsM2bTgw0PAPXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315608;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EkoGDwBZRDaR+eLblolWrct+ByQtqdaE6MOCuzglW3OBLCEp7+BuM3p8NY4lErjAi
	 dSEwtGFoHiO0SB4HX5gCbwALV2cFpsqA9Ecpq31RFuR1Hr4ZHSObH5+tOHpvXkMstB
	 XYKL8/B3NOJG8/IiTjBV7KG9Z2lbHWk61eQe4mx5i4ZWG321TUhmRujBCyXo/sZkpr
	 O5Sj+YQxxhOEtZoggI+D9pgkJz9thNcIcnBONTuYWjyra8MlN94ChhwaYT2i/1khP8
	 e20nv2lHbxgZlK3XMRKQQ1wyn7zP0/6ZK8gmWiaDJCRVrtlAPzXbzdEiBybsWsTiAq
	 aKlwgPSbIyhhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7198D8086C;
	Sat, 26 Dec 2026 20:06:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AFBB249D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 95FBD40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7_KQSMcYHFTz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9B40B40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=e2iulout
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9B40B40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2NxHzDNbYILhY2Nxi17O; Sat, 26 Dec 2026 21:06:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315603; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=e2iulout2QOxqc1viz+v6Beg8CtMackC8vJj8VqdiUHjz2+bQBRiCaDEpzAmpijtJ
 29tXqtAagDIvK8eFCrWUhcHkrZyojTc66jDnLkCLErAHBIaxKH83hASeRwQIwYJJN/
 PKFlv/LDxzcrMds+GkYSh4F2WecFtBmbbkkR4UOKtjQCH+xKicr4/Hlti4I7VxHgaJ
 NzwhpD8y/QXfQ+tr+N2/pBMoF/KLLbQGUXB086FKuBOZDHgcs2i917FsfaE/tbiM3z
 mDQjKfT9hdbytnmRHVTwTGQ66sUNYTqTJPmJlLpvGQwH7CsTRLtKe4RM1I4DBzpYYX
 0XcayiCP6VLhg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261121223824.420727-2-angelo.compagnucci@gmail.com>
References: <20240212021255.246556-1-abiliojr@gmail.com>
 <20261121223824.420727-1-angelo.compagnucci@gmail.com>
 <20261121223824.420727-2-angelo.compagnucci@gmail.com>
Message-ID: <179831560384.1338684.9560061306958402217@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPee2zSlH0gO21sQVFWuFmwSZUW85tGAfPHqZ0P6p1hnuy5PVLOR02wzdZtQqNWsdCLHJjJG+BImuaKLIBr7oiWr0vJhBH6OPraTEUlOB3eGBqf3dV14
 th322qYt7p47rFeRd3XStW6qp7l+u22QUGUSPm0MXFfrnopxX0SxrZ68IyiQtWRoR0QxOva/kl8bWUh3oQFq3zgv8eDPq29S5DNqYboI7WxWfh+Erb1QiE6C
 kS2YY8WQgg2xTCPu5kxm0XmOXplwruP2hCdRLv/gHxxsphunBfmlohOwdWVaO82T
Subject: Re: [Buildroot] [PATCH v3 2/2] support/testing: add micropython
 manifest test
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
