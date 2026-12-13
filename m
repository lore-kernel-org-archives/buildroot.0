Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB377606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rFty9pPN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A421F406DD;
	Sun, 13 Dec 2026 21:22:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pMuKx3tYwIoI; Sun, 13 Dec 2026 21:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C59A6406CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196949;
	b=SFRVrKVqtANi8VWh0p6fovEjEsa0Yd9n1C1WQhXvd8whpcD5KTwGE1Q1IBW6k33qYwVU
	 Kdx7Ko45k+d0sK0gc7mySlxRNlBDpmR3QaUukixIrI+qdODXMB31lbdvy42KkK81rAg5K
	 hXSiBbWlNi3hdC/SUXOeDU+b0senE0S+NicKOCZOamUA/CWQSYvn+vL4DLHks/QmOjJN8
	 UcOUFAYAl3q08Qz3l7eDqeqgfyfmgKzwUX4uElsXJAHkEN+h62WgLxwPrC1C53qoQ+7OO
	 yhDebftpa0Qqd52jHR6Eu0uTg+VbgV6J2iOsVS9cDxgIAJ9tLo62Z9BjmzQBhrRbU0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=Su4rEvj2LmWEx7lxf7AgJeglvSKF8D8w6mmV0pjl/+A9luVcFtQRi9WhN1YfBbnJBmyj
	 jybWLnBTYaqOIlszRTo7hxj+/U6ZSrhbnqCXiXdAtKKtR/tK85C1xuppUpmjUdN/0y0ay
	 xolATViXzfSxpPQ71eRAQ/KhtjZtetYNQhErPfMImOeg3AFVwWKF0WiIQ3PjVlhUwLp/h
	 LjeK74dS5UCZZNTiINm+qfJq2g+eh/SvGqH5bqjd30bbH0a4nBU2bS3SgAS+2mklbsev7
	 c7QcSYptzZ6s4f+Ye6F/l1KwUZWBCSUurbggqgUJMXY9BlsYcNEekk5mUvX7OYdgZJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196949;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rFty9pPNXrlvR7IwJ/vnKoIOlEm3NWzp3J8cQ5oXJki0PBbT6Oi+fmyCF01KsZM3/
	 TXVD+9mdsqeOXe1Drf43o2O8YUXWQ9HZdVeDfWEHFazTR/EQ969A+7C8893aCI7KHD
	 YTNLXxuMBJUas0FsFc7AlXJJzMHEMcl/uhFsmz+xh2eIAt2SFyAjfoAzsI3zkM2EAf
	 u8oAwo27QP4Ou5niXRf51nnAJsBr4KUCRQ6Rsh85rEeBYqm5HxdRFuYuosVG7+1L55
	 EMef7piAp1QvLxE7isPSl/oo6LaFll33zj2IERUPX2BCsf+8q8q6t6QIHYvW9voKc6
	 YPrwm24S2Sh/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C59A6406CD;
	Sun, 13 Dec 2026 21:22:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 560AC111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 47FA8406CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wLb7o6wTB8XQ for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:22:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87665406C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87665406C7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:22:28 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id BF908B00548;
 Sun, 13 Dec 2026 22:22:24 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:22:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:22:24 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-15-james.hilliard1@gmail.com>
References: <20261210223840.3536640-15-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <f34ca10bb2eaf68cd8113a9ed74be7f3@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-idna: bump to version 3.21
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
