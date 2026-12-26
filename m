Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908C5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZwZ1q3H4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PvDuicDK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 685D8405CF;
	Sat, 26 Dec 2026 15:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DPXY3-Trv6bJ; Sat, 26 Dec 2026 15:44:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8DC2640556
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299846;
	b=tUPtBNvjcPI2VtPi0eKR3cF6mtbaBWvf08onqclE70/qvqQAO5qe/3x2YjNHEQE1yI8o
	 3NRQMTCLnq4O21NQZ3TX/xotv02HHtKCBBluLcleR7FtpXAFBCl9LWso9ed0DspJWcFhy
	 MOmdm86keg76p0rp78f/PueFIcTA5BXe3Z+h598DWU/4VhJjgxyAvQvzH3E2FZ2Kcas17
	 maZSdnlE2nh59LJJp0hx9g7EZlJqv4swTgl7nyxv/HauGf4CbFV8stCUbNyZ3R0SyDXTP
	 h391oCBfRp3S3GzLAwxrUDIVVMthmlz2kp5mjCTS/HJ6W0EDlRWrReAc1q6Oq6+jXsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pUU9gaPHoM9eQcCCqK69wz8jC1mLQyTl5Mjer2OGJDQ=;
	b=gpgLEIXDYZszvNeLxFdzo5s9Kcsxwgsu1YMlK6Dr456j8/1mA1dnZ5Q/2K5uXkTXSBth
	 m9j/1mZr9deourVs45VDX5Xnx0Zc4yQ0OOvk+xc/BAAa1r+DUgfjDoiIZxrA7WGiD+zYi
	 3bk0fqCfRwLOTqOqagdVcvAUqI6WNEv5CguWq9GLXt7bet43rUrlGTZtlVnqQN57gihxV
	 M16lHLkmrY3KMbfMlDC2tsPDvpo4f5eewqSdTFyL06pEJUpiw1B+RNCg04CjrlhV2x0Qn
	 NNeM2zN4771BwcnWBahLs/HxlZ9Aa5RiUveXX05GEKo4Km1bMkV44NAf/yahHwogxmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299846;
	bh=pUU9gaPHoM9eQcCCqK69wz8jC1mLQyTl5Mjer2OGJDQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZwZ1q3H46eDKcSNfpecEWimx2BR4GLk3oKS+de5eX5g1shR7qdTLTsBs1g9NBk5wN
	 A1JtwDN7VyRJ3bnJFxg7puR0pVOMdJBvHJkZwabKe1S1cgleH934UoomT1PwESqE46
	 EUQ7UIyJuF5zLY2eIuV+CWJZYyGH5ZssXXvQr3sFbM3o9lAjfQ++hva7KC/wpYizuu
	 SFpIqHrxLqt4/af4U2lQjOU2LDDHuL2WSo15NKuI6qVNnSrD69B+BC62RZIQxOP3WF
	 oaaVYLbZRNarycjydjgAGO+Kk8jkNZzazIKfDTd60tcao2kXovuuZSdne0/Bvk+zqu
	 g/+BDcYbfyXyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8DC2640556;
	Sat, 26 Dec 2026 15:44:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB84B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD3E7400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9Qs8k9VUVo9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0FBFE40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PvDuicDK
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0FBFE40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTw3x8CJlct6mhTw6xIZe3; Sat, 26 Dec 2026 16:43:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299838; bh=LtuWdnyPinHePbhPA6+iPGXvUo/BPw4blNFPaHqzwuI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PvDuicDKZ6YbduHCirfBab9Ed15fm8FkrWuml9klAEtSD6xf7g+robwctL02t2GI6
 SbLti2ETthbVF0fFcFH5WNM8yK+BmObX6Z/WbZOVOha0I16e2ASZ7MeLNuasRrp57W
 ic6zncfRNCE5JZIvG2xk8tPPJrjq8lyWl3VVOD0T1wjo6yAK4rKkl4yk/3yyxjntOU
 72VA0/yqRWs5DJtC+Iq88haoNmMPvBmHu053tvxfibIi3emEEQ7MnzlcID1E+vYLMC
 6vdFDz2jLgMrn/6n+KHTQcjt6OpEBVNE0Ge5JCmwpAwWDMEXUFxBUoff53riXnyYIi
 gFq4zrqG5YvrA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, danomimanchego123@gmail.com
In-Reply-To: <20261110115414.2461707-1-yegorslists@googlemail.com>
References: <20261106083235.883772-1-yegorslists@googlemail.com>
 <20261110115414.2461707-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:43:58 +0100
Message-ID: <179829983875.3125045.16522591706708875674@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGXLSg0zyp+yGigtas19riJ0IrFy3tWpescBrbICSL4TwT9etJJ0WmnfwomAobD/rWXrzQhPRWUiD930kNERqLPiPR7/zEI4glXNnyPmmPEB0AIstVTl
 mODqw27dsQMOFI07jGrkBJPW4bCU2VQowYtUKXqC9nRVWvwL5UvO9p7wp8fU8rT8fE9oz0ObRZarI2ejHPp6GTSZjLdAWTlQccvLo8pG0DmGzqemCNmpzFr4
 gmr34QSp5WvJM0SxsliB2sfMbfzZ+8bWJhuTi5iVPx/DMMwK8+qGb+60WqkJGChHj2Fmo85C7D3MSUiOu9Km4g==
Subject: Re: [Buildroot] [PATCH v2] package/libwebsockets: fix build without
 threads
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +-#include <pthread.h>

I replayed the diskcache.c compiler command with pthread.h masked,
LWS_MAX_SMP=1, SYS_SMD off and the pthread header probe unset. It failed
at the direct include before the patch and compiled afterwards. Both
ordinary threaded builds passed too.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
