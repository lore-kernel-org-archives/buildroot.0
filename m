Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADDB606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WlK0FGiU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 692BF40655;
	Sun, 13 Dec 2026 21:35:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KhFOE6HQnms4; Sun, 13 Dec 2026 21:35:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94593405F3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197705;
	b=s/i4kSZdjU5az8wXcN3hylXmW0OnN/estSgtTeVbcW6feaNppJooQNZg0ihQvXy4zc0c
	 iB38blj2i8T32ss8pyq9eNKH6rRzjKCqL5z/N1X+ZyXYNzkT/gAQlI7hp7jClCaiaQrOw
	 bTLiFh7JV6GbMcbyfdZES+Tu9/GjUThj2PcDTbA7H+CWKmXtWBAXDMozurueNItzJQ1T5
	 BurZgjbjdn0VKpaV1dfCyYdGKcr1ZZkrozte2U5S0P7TOGaNKG4jwANgvDIhQ988Ol3kO
	 PDJ9ofza2v2CBwbZr2ss+GUWkZRMjcbo2dArzqLW/AnrgwjgHmmwVvPMpiVAKbmkxJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=BqVxexOsCaPcoFvg1E26iiuF4IVExU68JIb42sR2R6ubqB2f68Czmx0NA+9RdLLuQv5j
	 b7TpuFa2D5kRizWyxfAtZHSzvzIqYuJmM0d/RrR6Vfc6IXM6JXyQm/IomTnatCxtyrnIG
	 OmA94WXs48RNgmxWJSQgghCtHupV7RfycD1tUY1ptVZHxEIcEcHKJ8fXkv7QURqaJZLZ4
	 qCprMpbRfmv4RgYxD/EFwCWJTU2ms+HBgp/5fOKRP28IbI23On8gP3UHDTKvbOpi8hfFv
	 Jm7VIHMc8NoJkGymBDhLEWOW/KSTMPq7pE6BlFajX1Tb99x8jWSlD8TMbQAV/1uFpPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197705;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WlK0FGiUCfPTyVySuYwxkYB8rfk/Ptd5mklN1kfjLRH5UmlCAsqBEGXZH8BH0WFBh
	 Z0tFp/lyE2XDGAW0Ht1/um25k2aD6d+VRMiITzXcwKCtD81HeXwrIEdYRpjGqYYQZs
	 MiLWlzzE7rtW5vAk4Zd+oBl9a7xZWBfetQ2xNvpt39VsEwcCTDY60JOhVCoS08Xo6L
	 Uc4Fwih6D5IHuHs2y7ZXD0Q1fLdf0CSVK8tYQwUxbXhrJqAHmvdfNd0dVBxupVVlv8
	 uajb6TXM32CM7Ha1oE40lz5h3jjmAZeZQ4ktF3/e+RNfZxU/7BKbwlzMxSogFPziqD
	 54rrftgtpf4nA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94593405F3;
	Sun, 13 Dec 2026 21:35:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E1FC372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7056F60645
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OVlqJ8QAxLwz for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:35:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6B9260677
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6B9260677
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:02 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id BDBA75FFAA;
 Sun, 13 Dec 2026 22:34:59 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:34:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:34:59 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-41-james.hilliard1@gmail.com>
References: <20261210223840.3536640-41-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <27dfcf892c3303e1748c18f698a49d7a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-uvicorn: bump to version
 0.56.0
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
