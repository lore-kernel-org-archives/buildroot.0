Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B8606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XgiiBUvF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XClI8H/+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 241094064A;
	Mon, 28 Dec 2026 16:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TBq5_PiYzH63; Mon, 28 Dec 2026 16:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3EC844062A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474249;
	b=QYhpKDz6m+Wy71d8JnPoPH09LJkGqsP8Qnp4lSccW6lyrsaKNl0UQPfft8GV8NUp+Ia1
	 JAEEoqTHsqPpPwWFL6h8GaSjmWDAeyfIITtpM4Suav0W4WRNvKW5R2ySoyFd0yesBTpGT
	 MfSE0kBki6g8jU5u5y+R2wLjmqhdeIXtQX6gs15inbQXQZY+dmSdbSPN/YADWPjw3NwYg
	 vEn4uahPOq5G8prwPQVciZuvRzKjPr+M9ccwDwHhNdpg81eMeKZR9mO0hg7LjfAO0OAJp
	 +mX4kHRZ7e23GvlPm3Lq25GXCn2KhclKWtsrOejObw2ldE21TxWrTQ5LlZbs6Ciu1wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=otTXrFnHy/hnzperHKsBTqJBjjw7KpG2varIeJUOIME=;
	b=EUumW2bkjoCrG9BRmww1FuvwBviX/L+XO/KNb2Sh/+0JZ0RuapglcUv20t29DgbiL/f7
	 ZNzVM36w8iOJ7tSyBxCVAy5TA0R4BvHeGfQad+eRfZlNRAfYh2XRbQA4NYXkHCSy3xrvk
	 mWlM2sdwszvnCDBQRJd9MLz5FECjPK0ZBL+w5mKk0nOVyICiORm12DYK8tCiqh1MlM6nv
	 AFpXw8V549nbZcnOv8OQ5V/mN51hyniomq4SGfO6JdrGT9fQQN8jSdJCsDokg6qvZDnlJ
	 HxBhHmWcqsWDh+KZywxaBb8j+Hsvzw0Yv9V1Hl4gNL7tjRAGn4lxGuqkkHqZtcLRSJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474249;
	bh=otTXrFnHy/hnzperHKsBTqJBjjw7KpG2varIeJUOIME=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XgiiBUvFoh88WSnQEmvPmOqhxYMBgeN2R8m0FUnWu1qoGTnRljpb/MFyi8ZW60dSr
	 Q6KQV37D9NPwLSRRYp0aPLIbAW8Gm2nNAEsrESMt3WlXTj8ALQWBzocnuC1EjHA0Vh
	 I+4D92yZqzmn/JEVmU97y9wBrTDx0OhEkvNT4QzkEc3xR38N/cc1O2xCrQF5LzNcTn
	 41Yb3msy6MTv05RtT9Hi+OKRz5q9/lXdXn6Y5lBq8KbOf1CxhYQrK8JAbPdrMDq83w
	 3ZkObCkFIBD9sGKfzu1rhfPUabg7ZRd6UqWVDqr8sWdvJe4jHDDrC9hUEFOK/O7peH
	 L3b0TmUY3siCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EC844062A;
	Mon, 28 Dec 2026 16:10:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 93E883C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7A02D80A78
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0fi8Lidsb7j for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84D5F80AA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XClI8H/+
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84D5F80AA6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:42 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDJ3xOysfLOpziDJ3x6WW5; Mon, 28 Dec 2026 17:10:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474241; bh=T+JAaRSmzBOEieDVV8GwCy3L1LblpcxrtVIJh63GmVE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XClI8H/+O5XNXX5Zld6b3HYpu7gw4OKSlDfV9TmVoSv2+sGYBOy9CY52kVm76utd1
 TY/auRCQIP5AMUZtTElzDatw+UHrJZYBelpkkxTB2B+VaEmG99YpMGvl9RiVyv+aGY
 +o7/Jg0NA7UlCjj/1vmPrsyh0oXcc71xaBlq/FEhS7Ol4aHfsR71XDCXFcYVZqg/7w
 0zhikIYxmmsVVSWMLNfJCmkWIIGtvn1WaCx4A2wPnREGZ7uCU1frIXcmeDv9w1Gv0K
 3/z9UWyM/OcGl//YRIDnOXJyvgAEse+fEeDy0PiMhiSs2YBMM3SClgeEnKb1e5Vn3I
 7Va2xmi4xP5NA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 17:10:40 +0100
Message-ID: <20261228170951.1736473-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207175232.3227088-1-giulio.benetti@benettiengineering.com>
References: <20261207175232.3227088-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKrGgcmW/leNNUunESHwun1yf8OIUZ0G+ScL9GL9veeGzEAjS/3YG31JZeUk/TmaExihYyH7GUvS0XXgma5fOr+aQT1kkthoPISLrHGyAscB7VHRZkyr
 wmxw32AArepYHJhbI6d+PcFJGVOzIedyWUTkS++h6Q3El79fJXK3Ww7Z0xCYesD3X5g2lOsyEYjF2ynsSD9rbgR9dWZc9Sf9UygKbq+3grb0fYZonrJ9CMVO
 +hRYcS+Wd0GYgrdszlE2kB8GiOtQVcjQwFwt2XxTbzZLfunv6GgXD9cPXWuWWvIwCVpPNdAFLsPfV31WdCEFyA==
Subject: Re: [Buildroot] [PATCH v2] package/rtl8192eu: switch to 2026-12-05
 version on branch 5.11.2.3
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/26 18:52, Giulio Benetti wrote:
> Branch 5.11.2.3 is the up-to-date one, based on a newer Realtek driver,
> and it supports Linux up to version 7.4.

This also fixes the build with Linux 7.4, now the latest kernel on
master:

https://autobuild.buildroot.org/results/d0596989a9025b58da4bef7bc26ff95e552c49d0

os_dep/linux/os_intfs.c:1722:38: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
