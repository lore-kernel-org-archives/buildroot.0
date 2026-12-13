Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6B0606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JyNGCSEW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2BB880DE7;
	Sun, 13 Dec 2026 21:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JovP3db0lUli; Sun, 13 Dec 2026 21:23:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E15280DD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196994;
	b=bf0uXkULUZBCAJZLf/PQzueA5j6VPtoGJF6sHy4e6O8Wr+uzUb+skRmcI0P3fK2mAZfm
	 0IQcbvTSzJjkR6ruTVrdjPsgsoTxun3Rqf0dApRfxZegVyP5F69l7eJEbwnGjz0dKrb3k
	 Uous0RfL3a9JITe3Xc2mE21fZoj3LjlFCLD7AAQpBGt47fj3bPrJalk3hhEjdYMmDqHJ+
	 3M7znS3LDGpS6vb4OmjYtWOAr7PvNqG/fdJZUr4rO0FeVMrXG4d9yVlE5y3wh5mZZvTQK
	 qO8cxUfB9oGzag3jvA0cVztf7oHq7nlEOjCcJUeYJE2BokwuZ9r1xpzARDWk4pxTx8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=QEowKrbRwVtbeduB6Hb39NXEHhKwFfxjkjYbydDJiiAAU+cML/KnXWTyzz7izesYJtmS
	 8YLxolzSZhLdY4Q8uZNl3Gx2QvaoKLgz6fwzDqgUiOzGDCiIxHTQCEBciw//XyAkqvZFF
	 D55UzogynbDXU6LZI4VLOyBS/w3UREDJDoZ5JZ1GZ/sl+Iu+FZsLtaBkDxoYeFh+yUPvK
	 9tep9jzowfawNoZlsRWIVL33aLMPXCQ7RpGRCWwKIkuIxgOb0K8RjfFHqJ+5L5JEZvoqR
	 DgDx6f2S9ENcWd++fC5csax0LPh8IVrWJbN5U+EovjEUTd3YL7P0H6xI4DDaBd2UDmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196994;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JyNGCSEWIbS69Eq5m8FCBP4YAMby9C8OxPyMg6bUiWMkNdS11Ddq7vRt3HDY1H5Qx
	 m53Ll++N0jsKB8ykqDqugKxfYSGHGQwx02VtMSMAGezWB2njxeceBep8P6Tt09NLkW
	 AcJ3ZUWB3bT7he4RXHXV7FTe/Ju7uf+VIgUpD4zQo3TpMlCs+hCg4l4eivUri7gRWJ
	 ssQcz4cd8vx5rj4wuB1v5ytnMA4wUV4J3FB3F8ufhyW7Tou14QxaJowOhmi6TBmNJb
	 EKGpa5kpfpxDQHQCCA9vjB2iAenHrk+TGGn0MMtnuaGQLzwRvt0CbaAUnVySB34zm4
	 rL6Rqbyz5f4cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E15280DD8;
	Sun, 13 Dec 2026 21:23:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E27B9111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:23:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D425F40352
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGfMyB4Cj5Wc for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:23:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 371394033D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 371394033D
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:23:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 79F5E19F57E;
 Sun, 13 Dec 2026 22:23:08 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:23:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:23:08 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
In-Reply-To: <20261210223840.3536640-16-james.hilliard1@gmail.com>
References: <20261210223840.3536640-16-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d7f83cc0f5e44e242883c9d1af8744d8@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-jedi: bump to version 0.20.2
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
