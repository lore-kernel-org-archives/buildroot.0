Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED72606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FnWnoOYb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B122406C6;
	Sun, 13 Dec 2026 21:21:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GrFdoHUqqOcF; Sun, 13 Dec 2026 21:21:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4FB6406B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196879;
	b=KWJUZ9E5IQMNZ7ZtE93N6z42FvJvIlxmLIgEqLLdCoC+tr82M0rHN2Aq7XDH5JImKos8
	 pc9LPFtt8108kaxeBDmp3FrP6HicHGGNsQ7WSd2tT++udU/zgGfdp+tI/UuMMD3UQibcL
	 Z8v/fO7I1Qw40WUGru5C1n5U/lWqCatkzW+nVJaaE1C/S9HDqKoxlk0CU/4TFbJ8L/FyV
	 bMmT9iFk/dzteTrwuXNp6JyfOsv6XfFFGAzbsXYcpmQ8cXtBlYa3xCVUSYeqFq1S0sqzz
	 8Kg/tuNk7XYifvwg0EoDafJv/y25kknUvZcxk2vVfuUPp8rljoVMuopFOqTVtoBBBWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=SsSkRJ0ogvTqc7R7BRwzv75y7+ORql51gLqNflWGQOudKVvGyz8vvBM7qEYUhUCgGZ2Q
	 fP1OiMB2yOVHAa43gn8EA0i8x6Hm9Poa5ur2hK0X3oWirL48hsDAlmycsk7rF4hGOfI2D
	 Rpyoa0zH5LdgBqg/p3Ntv63Oer8LcExVlmQlcFiYFwqD/kA/WISU/294tWVemkfaw2xig
	 TYbOseXmX1Z2/Xlb0/lXJXE+C0v4Iyz+GB3A4wt5AlAd0Uni4yHfCla8IQoudMQTvBv0B
	 mNPa/wC/SKhgc4zgzmi3DHNG+/ey2NhC/b8U/WmwLJ8ooC966QYgUvKb47QAR6OA4xQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196879;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FnWnoOYb/nXwNo0Sc6MppWXD9kUsO9ok3uAyRZ+yYY7zzDjMFHN1wcJkgk9LP9ZQG
	 GdELh6Q8DvboVXVkq6P5HAiSeJZ2giKcOtyXTZD2U/CwE4APtvjq/tzYkENpds6JyA
	 TVX7kVNgitwR+U8/OOmFo84kll/suCq1+RrWS6xrge18q1O7EQq2vGV+WMrYEGjrts
	 frWeOK8Kr0cJtpTnKy8V+wlUbBceOcLeL2qzMaHuydsveVMFdNFaUJ1JYDNfFtlFpb
	 0P0m4qG+1cNAS3B3geJtluW8EjZdhr2bVOIOj/hrbeg6hLyXlZhMInA9Wutpi7GAa8
	 kfoI6Ue0MMcdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4FB6406B8;
	Sun, 13 Dec 2026 21:21:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8925C111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F6DF60664
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PhJ_ddaQhmMn for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6DC66063F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6DC66063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:17 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id AC4DD13F86E;
 Sun, 13 Dec 2026 22:21:14 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:21:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:21:14 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-12-james.hilliard1@gmail.com>
References: <20261210223840.3536640-12-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <83910faf850d1e8728b61c808ec9316b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-google-api-core: bump to
 version 2.46.1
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
