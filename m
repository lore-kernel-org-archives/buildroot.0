Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4986606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xi68pxpC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NWqkuzPR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BECA260B21;
	Wed, 23 Dec 2026 11:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cthi7u-r0Pbn; Wed, 23 Dec 2026 11:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16C8760B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024207;
	b=WCfu4Hg+fd/HmTtoTfOpeQdOLdPfrdaw6yXg61nmWGOoxuQ9fxa1+6kmNPuPCjTVAbXU
	 wliA3nZHbvGDB6fOXEkHdIBtbCHBnJ3Fywthx3ObydDUrrZsoYbQIRyNJG/kw3WhzvfsW
	 9sW/dJ/gYx6D/PtGmwR5st0WodE5DFiwGrHyrwMKQLtBvy/kb4xhG3Vp28cCmS2Ku4YZG
	 9TRNO0GeMAS72VtlIEX4ZuHdhcHp2FgL0P3HXQiZ4iDp+STXe/UqfxWHNMHZcGmkormAe
	 7esUGgK2aQCh1UlnqSgKc4jMaWiI/M4qTkaXt9+jB6Pr0tSlLzCDc8BLzp1JO2+u1cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/A2lX/OZftlwE5IDz6LFhgUuKUzx1Yx+J6/q/UUE8mo=;
	b=XX3ykfff3HkBrQxy3/lUjvTijjCQ0bdhplu2ZoHwx9qBiM7u8w57iIqtm+KOrTPHqKK+
	 Bb8SOJgqwA139lfu+BcuropxB+un2sMga5gp1ZDK3LG50+q4BoXHYQEZFmA9uxleheAJU
	 jBwOPuo/e/PlSN6VeU3Nh9Bvc0y/nqjjnIGy1sP/sBC/GRL0x6rWTiRt7JsgZLncyjKoQ
	 HCavAuVPyBmdBSntNkjBNWpkym8HRuudvpnq6dt4qJQgJke+Z2ICnrtYCF/1tJpM+HvIy
	 RbwjRZPQCdEJHj1V30j5zRRQovLkS/v7mkjdQ9g6gXsPzvjNjo7RX+VnNtqQYTA2AsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024207;
	bh=/A2lX/OZftlwE5IDz6LFhgUuKUzx1Yx+J6/q/UUE8mo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xi68pxpCJX2LCrxlbvikSeIwW3eGMQk20qKHZ1uW0SPA6JeOEZ5D1D47A8/n9a5R6
	 pTcAlcgXb7UE0nE/c7fPGKtkHzfSZAD1gY58xxZ1yJLwGc9P1hziwO+wtPkyEFDTPI
	 c297uKwRuasu2UldKdllv/0LU8x1M7VlIX2bJXavGCpeGPOVA4wjPlZDkTB+ngO6GH
	 w/9SPWPwVZh2KS8IpFyJDi3wxjvxJqAOB2vTW+H6rSRUQKmGQoizeHZcQGO1CVYnHk
	 8Dp2F0xarL6cihWRfMq9Rh0wQ1vhBOZdVl8skw9Bynqafyyp8QXOCxlaE00BFpAy8R
	 DEi8SsbMjFGTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16C8760B13;
	Wed, 23 Dec 2026 11:10:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AA7075
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1A54D40B48
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ta_RyoQ-O3hs for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4043940357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NWqkuzPR
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4043940357
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEIx6FoV6VShgKEIxiLzz; Wed, 23 Dec 2026 12:09:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024198; bh=hIdjAQZUl+OIqfq10q+FnrSUzvucqMDQP398LNdXNHI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NWqkuzPRsOxP8N2652mTFc7zrZO5lJJ9UK8OuxZnHUnl1PSlnAvm8CpG4kLAmOEaS
 pPuNdQ30OIm5M43VkOOdEWsT+zJxKbg41KWCBBfgoWQGrzyP4JbAIgG09eMIksu/Q3
 y1oovJ3eQAg4vljnrFYJyi5HK0SKeMTkjulyPjlD2Cgooflj0sz7X+/gJ/954r6An8
 JKh7ZGe8MPy4GatLeZYShlJvmY175Tt1kMWJIgSwG+8q4ItvLC3yHDiebxTsKhQue3
 KLFeoSSA5m4b+W+8pTXgEf27LO+ufeWTmB9TwI4qQka+sQ+plCL9m4oULcuOXplsaD
 1g2SJPi/ipJxA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexandre Ondet <frcomdev@gmail.com>
Cc: buildroot@buildroot.org, buildroot@bubu1.eu, james.hilliard1@gmail.com,
 thomas.petazzoni@bootlin.com
Date: Wed, 23 Dec 2026 12:09:58 +0100
Message-ID: <20261223110958.1753693-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260623204933.1251-1-frcomdev@gmail.com>
References: <4392c04e-203a-447a-9160-370717fe6099@bubu1.eu>
 <20260623204933.1251-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP7i+EaONJ3Lo/5jIVgiAi3dDgJlPheRDG0mVmlJDYOdWWZyMeXoOg1AxQWyiR3Utll3vpfPmM+LppHjuiGMyYZXsZHvKYQrHUN+qMV84/o24NLRmmfV
 h6b4ARMR6jMzngLUfbiU7aZUry4XGPdN8PI/fTExmrbR6d2jJ+GnG8zSGowCXLBmt14/li43SgrN6LV1AnGBzInENPOnOqVyoYG0EPRT07+VB/VxrhlmMGKb
 KrJXGIh8hSrlx1ZqL4Bg46kK1pxNsJtzoiUE1sE/WT3LPcnEdI8WSfws6E4vNZ0hL9r0BmPQCiaMOmgtm5psBjAHMX6w+Ju2JVfsWvHufvqiIlNzUSF+zqql
 6hdxlTN0
Subject: Re: [Buildroot] [PATCH v2 06/13] package/python-nmcli: new package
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> +	select BR2_PACKAGE_NETWORK_MANAGER_CLI # runtime

I checked the runtime test configuration with olddefconfig. It keeps
python-nmcli and NetworkManager enabled and pulls in the CLI as
intended. The source download also passed and the 1.7.0 archive uses the
setuptools backend.

> +assert general.state is not None

This exercises the actual nmcli command and checks the parsed result
without assuming a connected interface. I checked the configuration
only, so I have not run the sample in QEMU.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
