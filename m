Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2288606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N6JkEeGH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=aoriHWxe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC49740699;
	Sun, 13 Dec 2026 20:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BvFiOwj91TlD; Sun, 13 Dec 2026 20:26:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A24E40669
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797193603;
	b=Zj7RHvF4LfHtw9kDLkiQequtnnkfLGFlYa73Po8FSZTwbqToTeDySduZUwLBn8pzo76X
	 5RGmT8TV95ZPbT1eZsk/g1tk8ikk9v2FE1mCop11lFqxhibbVDIZCQ+69WIb11zT6dMmn
	 sRmammGFacQSHjmHr/4uCpTrLmQwOemKOmh7TgCZcT4z1tEfpcbIr9fLvJa1JjxvGF8r/
	 hxBR5Eltx1JyN8CpG+i6K8jYgehCE5JF6NaxSAe8tT1zVc4lcWPBEcLx+FMZaNFZlsHQd
	 HJHQoUDBJKV7h/IJ/hZPZayrje2k47aYtCYGglzOTXPY5Z0WcdX9NAg0iV/jpbiq+Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uj0z696uFZj/Zf/limSgo1QOVd4JPgZQLCj2NWbEx5A=;
	b=GuiSJJO3p+WF5goPMz9Q2nUyzk0DE8ntaAlarIH0N31a+VVLlp7iKAymxhOds3F9nO4D
	 8s23LQ5spmlCiqEA1SSwIFu7H0yB26p80kfLoLZTMVKJd1ybm+ZY7kQHXvuZChK4J0QRu
	 PrtQy3xBhbIZTfAXkRRjh3BQCWmL/CB7ptrR9Hm2JRzO6O7gjMeGb527f3KypyXGKmNTh
	 HD2JKsCdqwS+R/IasFsFDFTg6/2dBVoNNh/DMUxwPZsC91lX5j90g1+jOn1p5u19nYe3o
	 ifZ9PAX3h9myvRAEy4nrE4s1kiZaH8JIxKX6CRVULDeVh4vZcdnxqt73VBOVFs6KLMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797193603;
	bh=uj0z696uFZj/Zf/limSgo1QOVd4JPgZQLCj2NWbEx5A=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N6JkEeGHa7DDJ2XZWLEckKxBThG9Oo/CbQ5slIAy48JniRnVDSwgqfVlm/NOjaCKe
	 YDq2BeTXKsrqgFvsI8NsigNt/3jyR1z1Vl1seXQL4oYii2EuCXKShNpm/q80kTasAz
	 V2I/kQBaZpi96cu4UveYhXbVOdgXp8lNGvVBxuFGVNy1sgcKX4AlfUC9DV4XtmQZLg
	 5M6BHNca+Pbh27kzBf3JbaNFCgBKnmGolHBezko3E4bm4GyHbpvZSqF1Ii/oM+vjyw
	 nHMhTel629mJa+HZIhSkrifMZRopwAQIS05wY/ofdC5j+2jz3YsbU6XqP08U7QY/Mw
	 yUd9fd+yQ6R4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A24E40669;
	Sun, 13 Dec 2026 20:26:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93C5B25E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7A76660664
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RgYyua_GHGvf for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5DA0B6060C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=aoriHWxe
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5DA0B6060C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:38 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=aoriHWxeHN5X68UvoxXjQAjYk+xOmoW0EsTVx7UoerXVKRHR3ejtUyxbAaF2+DPghbe020k70pXoT5F2NJxONfklLR/WbAcXJTSPQ7RilJ74wrsf0veLfTQUb0ab7g98+qrWOprQ4DbvJEDNWllC+8lKRcHxqTHHyDxYs2l4eWY4QhJNjt/4hR4cio5ICDsWxGVouf9e2ZYcBx58R6Lr4FlRIs/owSleIvPnGiyPytd4hHdxVhNTDbyLFQd/6tetZWKv+3a0GQNoSvrIXUtVmvtepFbs1QYirCaouR2sg60o1w04MaWr3evpa3W7z4NObEzP1Gh6MQ3X8cxfXAoR7Q==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=hXi5TnKZ9Jz4MPHvPvTz7g/rqakMPRH8MMTgYZTackU=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1365926857; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 20:26:33 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcq9Q-00000000oAq-28vo;
 Sun, 13 Dec 2026 21:26:32 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261213104547.71141-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sun, 13 Dec 2026 11:45:46 +0100")
References: <20261213104547.71141-1-bernd@kuhls.net>
Date: Sun, 13 Dec 2026 21:26:32 +0100
Message-ID: <878q1tj5af.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: remove package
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > This unmaintained package is removed based on Fiona's analysis:
 > "Considering the last upstream commit was 2018, last upstream release
 >  2015, and it's a library no other packages depend on, I'm inclined to
 >  say: Just remove it instead of worrying about patches!"
 > https://lists.buildroot.org/pipermail/buildroot/2026-December/818517.html

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
