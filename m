Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5253D606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oys296Ls;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IGKJApqc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA4BD40B55;
	Wed, 23 Dec 2026 08:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KRmY7rF73MCf; Wed, 23 Dec 2026 08:55:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A7A040B0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016115;
	b=HbVLS4iIinwW8NIYKQibum82ygfWmkydGF+JyhSJUGLzpLNmVywBjdZsR7Ne3bBSvfPj
	 L+gwagzFJVOCC8OLZzgvWChIYxRmlyDa9HhakPiOCzMjQjF5P2fmQYOKyZTlBNx8R2Azl
	 8Aad1bkX4N5qv8H57m2Tx3j+MBPik0idyMF/VmA0XM91ryDQEC4uOTb3whXR2fwOSkyX/
	 pg5cm5CKPdVg6FRQVkkA0/x60Fl1vDwY8E5BFQSEJlEsOf7Fd9CRX6fqp/rLPpCCq5EsJ
	 87yCVjbbrCF7eoUKWZXutXdz4ROY5zdHMxb5prF2EV7IwOPYI3tcCl/1KYx5CpvpOeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kt9mDfiv6Ct/3T0nKqoIAISjHh9AGYJtVGk3fMhNtZo=;
	b=mkfj/Z/XJ4DhkPgU15jB+uJik2NAmusVMPC6GzPts+nUhT8sAG6a5J9qaNsr9y4h5R4d
	 n25urDhp+rLOsFhDu2oVBOmCquXMuF2UalvfuJUx8dYag28gcujA8L+8mx1qSX/Ih6GBs
	 njNdDSydCzgLDWjJBeAbHuVpogtCBkcOhsxuKwaYEz7TJszQs36f5mX6eXwnKzLjSn2cW
	 +T9TC9TtNtdK2AD49tDtPcygIKOtPWT0DTMLQU0NTBzPK/1DttTJyLyBdXkTwiBszug8X
	 BydX9pMB7BlnOTkWthceUQ5eqIDKSIZj3GbG6lrx547RgseDOeZicZOLOBGXqB3CSMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016115;
	bh=kt9mDfiv6Ct/3T0nKqoIAISjHh9AGYJtVGk3fMhNtZo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oys296LstEEHsp7GPBZEgfyjAtvl0Bts5yRTnDWlAy6auuqJ8p1KG5NqC3XNuKn8Y
	 bQ32xNEyKA88t2se3I97giCWYOl9Lk88HeD7TeAiUwsRVu9EMzy0n5RTTk2Mqb3sEU
	 5xRv9tL0YA7TnbHB6LA2Gxbsdp+VF78DzM0BPNA8hjYIC+cTeVZQJz4xZcYXGWSO3n
	 3N+WipVjtDlo4fTEmn1yoLM0m4ohahX56/erdgU+86RUP6Oi7/3qa1ktPlPBD6aSVb
	 8Jniz5uIWOunM+wD4jPStxOKpwCHVIjhtjeCHcXZZv55M3RL6VkjU+R1FHnGiCmc7w
	 Zhtzs45UhoD6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A7A040B0F;
	Wed, 23 Dec 2026 08:55:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D618122B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C80C0402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id swB9ooe5A5U4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C45E9402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IGKJApqc
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C45E9402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7nx4WXo6VShgI7nxh84J; Wed, 23 Dec 2026 09:55:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016107; bh=9moRgbB4RFtS+660sI2odl1ZMHd3fsc1UnChug/bFsI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IGKJApqccIY20+dFAZbh8EPcFfQ+Y4tj6Ifbj+ZVtw8g5xjoo3dBwPw2qjiUEuAGz
 bBmuNC78FGGcp/fViMNZzKUp/ei0MvwFwCsDtq0ZcK67u5LkPUziAOYfgEdK64+vdk
 4VO8wYzfBnhhQNkvEAL1KjTcEgrQXYsee7eC8eWkXDzrbv18eOcY0W6DRtulgH9wmd
 SzonQaAYR97W2ntFGwZMD0Eq2fraTkjrM9jdRvDNnPyWh4XCHpsWpspn+HAOvfjXLX
 gYm/K0c0IsyzoR7t8So4Iw7XGATdexfcN92NMxNaevMzYYt4fnyoOZDZOGuXILUwIe
 Eh4nYsfikXxlg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:07 +0100
Message-ID: <179801602208.3730859.15802230836807539851@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260530170343.19119-2-chakrabortyshubham66@gmail.com>
References: <20260530170343.19119-1-chakrabortyshubham66@gmail.com>
 <20260530170343.19119-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCrMU4xVVxhGsyagi7CBG2UANBlVhc7BOkJjo8haSozYAb7wnAmxql+UvjguqIYWmTgVMV8uc35gtrBfitYdHe/rH5T6Id6DCAeBaP26iNurt4LazNRt
 soQ7BkB/hSUR2GBfwfoOr2lKrvlhdi200E1/1hz2uvQ/J5zj+AUZ9wU2QGnHo6e6/5lRabdTCci3I6NgU7VEFQTRidWgYrF17gfea2rzXSU5nwP9s7BmZTNm
 dJ1I7tvFFVMAvd9bu/oCGA31f/4tsexYk8cG5xhElPM=
Subject: Re: [Buildroot] [PATCH 1/2] package/libzlib: fix build failure with
 musl on s390x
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

Hi Shubham,

> ++#ifndef HWCAP_S390_VX
> ++#  define HWCAP_S390_VX (1UL << 11)
> ++#endif

I checked musl 1.2.6. Its s390x hwcap.h defines HWCAP_S390_VXRS as 2048,
consistent with the fallback here. I built zlib 1.4 with this patch
alone on s390x glibc. I also compiled crc32_vx.c with HWCAP_S390_VX
explicitly undefined after including sys/auxv.h. The original failed on
the missing macro and the patched file compiled. I did not run a full
s390x musl build.

Please send this change on its own since 2/2 is already in 1.4.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
