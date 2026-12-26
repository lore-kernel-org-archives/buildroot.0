Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F70606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bAR/H6gs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=O1iTcvzD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FB15605D2;
	Sat, 26 Dec 2026 15:46:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vt5qaO4x7Sly; Sat, 26 Dec 2026 15:46:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8BCCB60617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299985;
	b=EHKG6woDZzYelW21kKd5c33yv7m7Q0/zJ33Eb/E9EoCOOefQntkui1WGowTY9u/tBR7s
	 W+mabsur4ST5FvUszJ4tuaxNKjNqwHylE2hrjyxSnZJsOVnyW5vw5/t5/azWx3yAseCmw
	 usc80WYGk1wlWun48BP7KKaTA+tdDrjBMjgPGf5dCD3f2/fCX9nUYAdANixauXWgi+GZ1
	 8E5ZV0gV2AD8ln72ru/W7pWElL3n+p0/XWG41bQMdAzDjSkhd6QGa2Yevp7mSEzThl0r7
	 7rn6gq/AtPVGd3SDrSSQYP7eZLDnfuRideoWVVwZ8VEDIejsFu6PSKD2nWWavoLoGAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=BqPh067gEdnBsOTAYMRQJYdf0UGuCH4wiqu+QoUHNIc=;
	b=rZCCqZKuZm6gmY5EiQGudMBBorhsCxZofcExInSvyYX6nbQGRwW3Q9a2JpL/RtewIJAw
	 rIUTK07CX3Y47TkvpxxXmNnzJNYsi0m0LGEFY8l0Uwdj3lIWn3mgi1hFZokCbh3MerAXr
	 U9pG6nSsJo8/HGKcETx57pLASEK+5UPpYt6LGuc1fB90owOdFGcNgUHDA0KGoa5dUR/Sz
	 4HjOGfQ8niK7kcFLrigEPK5C9HnQcKmADnbHxTBwKzlEaKTqxQ7t3F8wbpWj44ThwAyPG
	 IwcHoCiOdtDhx2Iga3vGwUDYBOCEPbZSXlR6Pw827hpxd5pVZmyLdtO/DE7XwZ3Uz+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299985;
	bh=BqPh067gEdnBsOTAYMRQJYdf0UGuCH4wiqu+QoUHNIc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bAR/H6gsgFLm29BLLpzNxABslCMbymjh+I7CFVoFrNIh932HFuh10ZZCly6CxPV00
	 76wYOqv5AAXbDDTu7lzEgUbPFZG/vgU92IWegtUlrRN96JnHhE3C+qP2gpqRIOEFeK
	 nFnchBAld+/gZYICAJ/SQ3KTSdG8wZDF6JFDUby4eXGvAPAn6EvCwJ3xkzOf8Z6QRu
	 mJnfjqqYXq1Dwx2qyT3Gc1L1uTb8QxLnOxo2lI+/2MvXhdq4CxOXuvEkk1MmpNbYa4
	 5zW69Jho1UNo1Ni//5Gbti6ZLQzqlx8qISJFPHSNI1eeJmKT4/LMRPo6FO8EOp9fUW
	 zJWLAml9qcX/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BCCB60617;
	Sat, 26 Dec 2026 15:46:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25E3022B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0C07840082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ji7ZLkLTtkKA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CC801400D0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=O1iTcvzD
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC801400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyLx8DBkct6mhTyNxIa26; Sat, 26 Dec 2026 16:46:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299979; bh=X5O9T39W5xvjGSrMq4Cmh6WBMfLIJQOvk6dfM27ks0s=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=O1iTcvzDH/xVgKg+XiWoyz8lM6Bl4ZkKemikQzHIgKt7sgjn//eqCIYhqiYr+F4oN
 kpcax+Byx0lZomvwozhoxJFV7zR8snTJ+cPhaxoCjMtdy8DyZTZn7zDw1298vnHigI
 /gRV+N04XiluuXOVOOI33hOW3mvCYu/cb9VbTCwhs+kyCwu4rVMywYllLaFcmWMEN0
 ivXNI24M/0AmdHf4gw4DWepiKL7fYfZzQgItdmBeamNtlIsBEmd4AKPlOQSk0Ue2iO
 NIMVOUDfgTMK1dM2Xs0WHito/menBrttgW5wREEhnjxnM8P4UcWjIwcc9Ff2FmeGuT
 TFVBuvNKno+YA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, romain.naour@gmail.com
In-Reply-To: <20261118114406.3000754-1-yegorslists@googlemail.com>
References: <20261118114406.3000754-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:46:19 +0100
Message-ID: <179829997929.3125045.541904207374258141@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOAmYJEe7M47bNeTgj3bVyic+TBDJa2PbiJX+mkzW7vwkkgoah7xeSiVGHX42JXhhCJVBT4BPZbGYYnrNAmF85Qn7yEoJZ0XB07iP75YYbF/jbtoKQHB
 oeqITsfq+p2PrSovLYiX2iN9LoImp3Db66CVQQFJmtgggXTit0uRy/dLFz1ylBeQkO5Kd1pyUKyddAKKtHJn+4u3Th8csZUyhqC3eSYEh7Z4V9U5RwmBwjUt
 7o2uPsOCHyJmPJtxcYlJUZ6N8+ZS9vDJDfdT1dTlonEHG7YTkAV/fWGDCf4fxdSdNHvHs4V3dX/IEIqXLk6u0A==
Subject: Re: [Buildroot] [PATCH 1/2] package/xenomai: download from
 gitlab.com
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +XENOMAI_SITE = https://gitlab.com/xenomai/xenomai3/xenomai/-/archive/v$(XENOMAI_VERSION)

I fetched xenomai-3.2.5.tar.bz2 directly from the new URL, bypassing the
download cache. Its SHA-256 matches the existing entry byte for byte.
The custom Git and tarball branches are unchanged. I'd keep this
independent of the kernel extension change.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
