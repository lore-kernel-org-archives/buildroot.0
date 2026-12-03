Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76358606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 20:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MnGRZ9J1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AE8486094;
	Thu,  3 Dec 2026 20:34:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B5kLOEV_CW8x; Thu,  3 Dec 2026 20:34:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3F6AD860B8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796330046;
	b=QpjlE5uaymhvwYQyR3F+OhtjCA1Hdf82VmiSsypQG/RrpV9TQTpdXjhTNnwmY+SAZAsO
	 zwqCVYK6j4B3zyh/oJbrtRowSR7GodfmU6udJL6gNRS3pt6cz/3GOX5moY6SGQ+/+R9aV
	 Ir8+0CeADC6WZmmJV7GhwQLEPVNtk2sVzRbMAej0xNjtLVDTtD2ULR9CTYf7O77fzfj55
	 NmXt6ctVKn2XJHyEIG52tDEoT4lbmg9uYo7CyGmDXHPGkUOAS3G4g4AAIqBwopuI2gy6e
	 bwiUOw4Iqedn3AJv5LGafrP4ikfZvr//lMPyiEOVXL6D/eLSZsAVoF0PZ2qn44NBR6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796330046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=G7ZRm6fiOyhDR1Nc+oMTp+xVOlyh77ByaMTNxOi26w0=;
	b=WuEU/rIvdYHDedS5X+OyPLVIHNT8Km2HJlLFURGc7P9Y8S9cKjKfEjmq/Af6Pp7Km7zT
	 eX9WlLKUNMeOx26psCclec1L7spDPqKK4B2yxs/8Z3gjkwSITDjBBbKYJ0v6vwn2idGPK
	 dxKF4KH1xL/awf7rxGRr0IAMJHCXBU0LlgAlkmzsQ7h/EyttCNpMwA6BHZCqtIPuMDPAp
	 Tl6BIDw3p0VcKk5sXUxHAnx5XVgQ+q2IO7TGZQSPasJh1X6aF2dqg8CSen9/Hcnpv4AlI
	 6bHxclTrBKQBmAjI6uiPQFniq2smgOeb2IQH7YFMlc5/VmbPGDIeD5m12i4t//KXPsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796330046;
	bh=G7ZRm6fiOyhDR1Nc+oMTp+xVOlyh77ByaMTNxOi26w0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MnGRZ9J1k0GykKuXTbwcE2SgaMaXaX1HnmkAqRuOwgfGL8MBZy66pomN0nVU7tZpS
	 J4hkFCHJ5mb5zOXbt9mEDGualx0EYYcAiAuLDzXj+GCQkqnB23NOvRjr31r0BIgNWN
	 owEKXNLjYsV4aaUw4KIWs6fLO9iVM5B0zSL1jMqLN5aOwWXeBEkXVafrJ6p0HpsIcx
	 gbc1vIkuzvsZEklBKVGpqFEP7WcHLmwJr7peaMZ4P7A+cWRI+yIUVipYdZDyI8fmm8
	 p5QjHW+lo7fJMyU4nQ7crW6e6jIdbfT641ac7ta5bBPcOzSQzQObZG5XWZB30qTg8U
	 gGUpDK1YXKdHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F6AD860B8;
	Thu,  3 Dec 2026 20:34:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C186932
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:34:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 22B5540BF6
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8JbHTuxHB590 for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 20:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C906540B15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C906540B15
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:34:02 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 44A0E19F5C3;
 Thu,  3 Dec 2026 21:33:57 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 03 Dec 2026 21:33:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 21:33:57 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Guillaume William Brs
 <guillaume.bressaix@gmail.com>
In-Reply-To: <20261201002025.1461003-1-james.hilliard1@gmail.com>
References: <20261201002025.1461003-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d87178c33116b2c65bae152272f5d47d@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-beniget: bump to version
 0.5.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 01:19, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
