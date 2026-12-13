Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0A0606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aPkGIatp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45730606A5;
	Sun, 13 Dec 2026 21:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pN8tJALH9QJv; Sun, 13 Dec 2026 21:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0ECA76063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797198880;
	b=PupieVmoM4cpI1XAqNJ4ITmNb/EEAL31/HR+3N33LC3kBCPLQKNRVRbeOmd04BYEfBdX
	 UyAeVZaGq6jzFh7KLntYDskDjlMogAkDWhEonQgp9yaI9zk9GiIbaPw5y2wqRe1JTuoG+
	 b0zLeJqQnfkCb0ZymJF46ZNqNeH3U7AyTG5Z97XcspcjtLoqKlQek1NYd25gKrLbsns1k
	 bbApEfoOSZEmqxjGs/WpIy3wcMOCV8gedNYrhJDJUYzJ0Cb8BxkNBCS0XXcgWO/1RywJl
	 2sfa4Jt80e28xqNVVoet5nfCCfaIYscjdWIKXkuxrnQxN443bpAMY0VrUi4J31kJr0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198880;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=eeSKwWIGYi4nqxWj4M5GzsMoBojwM5IgU3jgsAKhJj1Dwo5zU+hAgv+YNxx8PCc2+7BT
	 cBVRYSqw/q+9Dnij0yASZq0OsYlLrq9e5EepiFmBvNvUHaFDos1v8BMYPeFKz6YysJe8C
	 gseTwzaumvkBffLv/SQ4Ei7/aYD9Nn4FkO8UPoKSyD+MTeCxjABx6cMLUZ9b6H+fCtGYh
	 LMfGSfuSutj7uQEBfFmvyIdIBhKyZpyuirA62DsRvib9XHLE9kqpcf755jSRPLLHk5DjU
	 wwEw+d1Usmz+TM2rnafAZbtQvFBNgce3l/eVZ1Zks9Dk3d3JyLuZjo3zRiu04/5/G2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797198880;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aPkGIatpdqLEwdBse1kUJdSAHSjD5S8uKrO3qaKMgPtLWXmEo2rnDYQoBTzrx4YGD
	 w92w/eCzOxAOYhRNzCw0RPZhPXkKbNYWqVX19Hu11xgP6mhKp5Zuc5iEgTbMMVA7pl
	 jDPxqbSOz+ZiQQc0KGodB0uY0xClarr4XXkMNzk6vEFi/XME0YRuVjN0rLH7fHnBmk
	 jHjcDnhVKCg0dfXp1TpjqP12snsSyRYhxvFdVEcTJDbMRfMOmmw+EQlDMhy2QxeV4w
	 WZ6EVN16UNysnGrMgKvqYFIXOGVqOrAYM7PCz/xwyXX449KYmWvjy5BMCNf5Ddq0ZP
	 hPxJyuKG7O39Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0ECA76063F;
	Sun, 13 Dec 2026 21:54:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 05883364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:54:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7AC1400B3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPReoN2e7pMN for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 44C0340087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44C0340087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:54:37 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 2E59E2003A4;
 Sun, 13 Dec 2026 22:54:33 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:54:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:54:33 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261210223840.3536640-45-james.hilliard1@gmail.com>
References: <20261210223840.3536640-45-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <dabd757a7c5feb2dfb4c404c575f0656@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/snagboot: bump to version 3.1.0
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
