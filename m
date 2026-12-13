Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A902606A331
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KsAp4yzZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12A5580DCA;
	Sun, 13 Dec 2026 21:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oDOo_fEhQzSw; Sun, 13 Dec 2026 21:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E74680DC5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196852;
	b=C5xemHpDgX8oexJspPaI3OHAPs9+8JLQqviGxGOzXNzSMvzVoaoGlY1kPJOyGahNIlQg
	 uKfbb8LZadRvcMD8QSiuFIQR1XBDuFXfH8AqBWVH8fpJ4pJgLa4bwzoQgn7R7w51gPLqv
	 RDLDNuI3/e1f/sr0nKKk46vVKxf/FCS8IlhexLMgSEVVC40UH3qm1657adcQgEKNeRezX
	 H6D/J6WjWLTj4DZTaiy5oFFAQg0GZy325W1L9UUW03Hi97amsRYzRivn7jcJM95jhA5uN
	 w2MAHpW07jUVd3WUDGNhYRu/7rdy3KXIjuXS38bBPFLTVA0dxHhJsuBNQxBmWHHPGZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=o+aR4WhvfTSg62By/oCpzLg/nJQlExE6aZppEgB6UIyeC2zu1vpeOfys6Dlvz09obhiQ
	 gO09titf6JZnankyo0MXhTcj/2vPYGUsQw5iMeC/8lzzCLOOWWV6HAF/5jeqJ8Z1LK9vn
	 rgPIuy1FywcSBYlwUQWm8jxP1NAvqoRTmJb3VkSJcK9fCXT4Yg4cBGjziDKXwmeSa6tjE
	 Zy4hHkK+RQs7EKRd1MF2vnR6tlB7ZTRr9uoOYkc9xOjJ1cnFCsnujWBgOtkeQnsmG3qSW
	 o9O6BLxJs8SGxBt42tazS6vABmcu/2hcqT8rbJcxYfWifU6ddjOG6SGlFrOUMv3eC2Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196852;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KsAp4yzZNkN2WnAAPoFRJbFX3KRqsmRryu1OomOR/gI98ldwVJRK4sppr/HwR74Yq
	 xJUlV2YpSKOsyBPjKv3fpkrwmMbRR/LFHmfP5NroH78bEcEfn5ri5dFAms1CMAp+yL
	 if0lJo1kz2M07O0ZsBizTONjuvCJdRLhD4U/fMHr2DJPd92mvzFMuxJLVYPZRCoUxK
	 /kG/8UZZWodsre5NbcPI2SezE/VW/pusY9/7bQUkUF1WpS+MCXV+/Xcsrs/P3bxx3s
	 SNUN/qMJ+YufrdmCyVne0oi2bGaFHDdLIGQjxWKv814bCjffDMCjEq8NzJtO2X//JZ
	 Ri+NcKQDjBIkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E74680DC5;
	Sun, 13 Dec 2026 21:20:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 92800372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8437A80DC5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IuMK_Fa0c0NR for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C40E380DA7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C40E380DA7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:49 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 5DAC42003C1;
 Sun, 13 Dec 2026 22:20:45 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:20:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:20:45 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <20261210223840.3536640-11-james.hilliard1@gmail.com>
References: <20261210223840.3536640-11-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <ea691dbb35609092d38f1202152fc17b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-glslang: bump to version
 16.7.0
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
