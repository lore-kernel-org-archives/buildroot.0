Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EB4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 21:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jp7OJq1T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 192A9406D8;
	Thu, 24 Dec 2026 21:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pshLjcTsg26q; Thu, 24 Dec 2026 21:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5B583406C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798146065;
	b=REfymqFmYnGd3Se8c8ik76OK+bF44LDmd2aAPcB7zDg74nNf8me1JN4zW0eaGFaqosp+
	 /Wm+JYZxrAQIdONCMLUtmwOlXCTZwaXK6Ml6zC9iYufOkTPdVQKhAPnrd5TGDFij2r4O3
	 4h7+OGAkF8yTCLvjVpYQ/YknzE6Jza79CYDqE+4YrOPnuVLdgNZS0BUPvEDHefBReFIGR
	 tnTZJwpNsKVBMhAOehrSd08N40GhKjlNfHRzUrpxKtNlbMeCSVOCjL3btOPT5Sn5J+XbJ
	 QPhWS2bLePQb4GlQTp2EJiGECW8z9MVKI/RwXTMoM5M+PaarRZ26lC6ghJSC60tfsDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=cj3k/HYXiLKrZ2ZQy3B059u09NlP7+LsZJrOYfz3GFs=;
	b=ZbE2hQ7I8kz7EFvsjwqop66noWpf7s6rRevCw1MxUt66n2m923LxsfmZgH6cwwsEpHmO
	 /kRHMRMpfWGGCvz9lB4si1wlpHLyB2D5xskrKyfOQWxTpN0ZvVWVoFhHS4uY5YAWobuq/
	 XaFhj2mgi6Xw9jNd2HAUpoOpoITqjQiaAyRlvhZrxLRVwA9ahWlq63V8JFLJuj9FIkFfi
	 JA16e+lfLhtJA5Y/llFx/qvoMNVPf7ejjGp7G/npvbFAytemJPt79r9LCpdM6l4yydtPk
	 cI1+e/wsjiGhua6vHzaJMKvuo5u07qxIW6qWxHHDazCphnQusjzdjUCRXjdC1dNQibA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798146065;
	bh=cj3k/HYXiLKrZ2ZQy3B059u09NlP7+LsZJrOYfz3GFs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jp7OJq1TQrwFXOHONx8x8hJFYJ65w+++387NjsA2KO3jyTgsD3BK6B6KoYg+rVptx
	 HAwKzd+PBLCr34dim0xEKt/O1GISNnriBrUeILSe/aWj6ZxCZ+bZSJcRiQR8pggbHG
	 NPPTkf/o/PzShnv3tXcUwl3dX95Sl2ezGpUxe4zlvXPNETggLyw/Vp4Psvyuw51hpt
	 X9zF2LkQd7LBseFEK6lZWqKXzaeSjZF1cB3fnYqYo7JPGvrwygMb4dGL4Ob851BriT
	 uyobyFWZA+0OaGijGJX1ZNNaw6V/CTiicbj9YQsgtv6CPvPHxTyn7IIIABqz4Z0cht
	 FU2feT6Mma9XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B583406C4;
	Thu, 24 Dec 2026 21:01:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AB9BB75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:01:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 91E75406C4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:01:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBWfvu72wp9N for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 21:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D14CE406BE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D14CE406BE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:01:02 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 4408F780383;
 Thu, 24 Dec 2026 22:00:58 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 24 Dec 2026 22:00:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:00:58 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20261113185141.778423-1-ju.o@free.fr>
References: <20261113185141.778423-1-ju.o@free.fr>
User-Agent: Webmail Free/1.6.22
Message-ID: <0bb5cedc7c7420fdd6bc5ea51929fce8@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/unionfs: bump version to 3.8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13/11/2026 19:51, Julien Olivain via buildroot wrote:
> For change log, see:
> https://github.com/rpodgorny/unionfs-fuse/blob/v3.8/NEWS
> 
> This commit also updates the LICENSE hash, after year update in:
> https://github.com/rpodgorny/unionfs-fuse/commit/e3e8b289f19047d7c6309eff3dc7a2c505229b73
> 
> Signed-off-by: Julien Olivain <ju.o@free.fr>

Series applied to master.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
