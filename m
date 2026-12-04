Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F89606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 20:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IyaXAMSt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 238CB40EC4;
	Fri,  4 Dec 2026 20:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PKFkx-wIrurp; Fri,  4 Dec 2026 20:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56F7740EA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796415793;
	b=ar1328NlENgxiffcqgoEmvkaENZbFhJEyS0rBLpYUDgwfDRtn9LE/VXTL/AaF5FoRPPd
	 gHC7qb1hhh7TkDs/SKQsiChj7TR3Zn/gcWXBNFQYOlmPejqkj4E649yOwADQNOL1Bsenj
	 B1d1rw9n/lgHYTs5tRpSzL4mwFLhl3n/caR6Xefy+4zbV9YUBBzv24oZ9dRFxgRHG1+FJ
	 FtltM2dLrR1+h8Y+GUZ//JbURGi0GRllrYb3iLNjT29wmbSDs/t1k1nNPX85OZi6dbon4
	 bufpzlRZqad+lExPvTzErpimJm/CODyWuQknRqId4fw8u6YbioheGfRLYlao6rsS5qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796415793;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=GGiGI2tx+LTlDDj8/cRpubZIrHRcVeS8jZLMQjQFcZU=;
	b=sfbSDXeqqb2vzXi5E+gIz/N9o2ZPFAIQFkKOpj7qONwj+PwuXNpPdFMG4HyU9B1PMRnb
	 k7WB0S54eq7eotdOU8UJX8XrejSsyUzvbyd3VDNlCgsYjbH1L7yo+Y39gjnHSp1NPmGDN
	 cPhY+L8f36YGenfkJmhvqVo452Ti6X3wJI0vtEILxt+jtZ77jvVBM8E+OBoR20DCZ5Grb
	 CtD05rApcTGx/rm4c/NoED9QbrSgs69DezrTPPlhIPljJIjWBu5uR3OipTECr4ZWhoTGa
	 SYLGNSlQS/rbyeN4qDKmC0LqSzZtZb6gXK2FShhtlIQ30tgtUh557HuTUuLx9Zq6PhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796415793;
	bh=GGiGI2tx+LTlDDj8/cRpubZIrHRcVeS8jZLMQjQFcZU=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IyaXAMStyuSz87nVLoJc99i/fJrJv6gtafqu+45mP78O+MvsxMaqV1YPaPLHraGuE
	 i1uyQnRbwUkq5GJCt9nIHbkpWjoXqfOy0U+cexfbUsv7wmVAg5t9QdKBy41V4xZgd/
	 rmeiy8TqSBojQSKBATRIgr/zCRLoInZ24s1771U4m6D78gOrFlUb6UbP/kUPFZMY0V
	 nMHgF3znjXc8MTCTJMqzKpePPYk8IJo11AsJ6sGZxybHDcUpT8/yfPu4nB8IwMWb0h
	 Wj3I1n42yAKfIWk8p7nvte7dImssjIhLZ/XNLAD07jAG/itKYkdcdjVq2yyS8tTYMT
	 V4p9ZIeIgpi9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56F7740EA1;
	Fri,  4 Dec 2026 20:23:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD42A9BA
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:23:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CEC0A82141
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:23:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3bFZnk4LI-Ct for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 20:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B988A8209E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B988A8209E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:23:10 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id AFD6478034E;
 Fri,  4 Dec 2026 21:23:07 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 04 Dec 2026 21:23:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 21:23:07 +0100
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
In-Reply-To: <axJjZRCuxq0wlDmy@waldemar-brodkorb.de>
References: <axJjZRCuxq0wlDmy@waldemar-brodkorb.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <a0aa0a42ce1b059161135c4f8dd37fea@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] perl-cgi-session: security bump to 4.49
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

On 04/12/2026 07:53, Waldemar Brodkorb via buildroot wrote:
> CGI::Session::ID::md5 versions before 4.49 for Perl generate 
> predictable
> session ids from low-entropy sources
> 
> Fixes:
> https://www.cve.org/CVERecord?id=CVE-2026-56016
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
