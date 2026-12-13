Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA3606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QlHSGFQ5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C50240B5B;
	Sun, 13 Dec 2026 21:36:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BldXXuKXh-La; Sun, 13 Dec 2026 21:36:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 638F340B50
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197765;
	b=bqSwdLHDAuBeNvkmJOQ1of6aeApZVw/8A4qpEsUdx1LqWLD2fTKWSF8u44bN3KB696Ow
	 j3PjoIRmC7n04sBwrfbXWouVpjglIc6eeKyDOcwoKGq1m2dA/4vcgbKAlFyg11dq9k/W6
	 dS+ItV1lvH+1Nit2ApVXk9FCXZ0TmT+4IHS04sXT8uPa2OHKrge+pQgE+CF0/AYD0vDCq
	 gissmDgt23yFIUFdo0UNh0WtDJAkIqoIjjjTotd+4bPTrVnI3bOKUs2LR0PT51xQ/9xmB
	 DB5R1J0JjymLNsGoMsHg96lPCBGTDP4r0/Pr6Csvnm/VMfmymv8zrw+NJFQcLV99SSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=cOJNinjlcUnXccFOBqFADdtznqxzh+ZH5rxUQmHGeiAjRCkQORNTImoTDl2jW/0Kvg4v
	 s0Udq72TaeVhhGhHK7oWx6tYHb+qFxs0t1+PqRSF60as8RcGnYq6xQd4yQZ4soqQu+5b9
	 tZhFBejgNMOZ31m2B0VSPSWwEChG6ZSrpmVTEDxIB/UV4sKM5AHi5c7t6amuTzeYRWvUL
	 KKDETmPyM2eW35f8FsMfKV3efPVCyupo+Cjg6swv2GRCfO+a/4VIWLAeD4hvnE+1z6Jtx
	 VjLfZTxHPoUuZnWLvvke5Wep3YJGg97eRdhZrxlkWSmvPwe3y5cw8GdyucOa6RWkOhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197765;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QlHSGFQ5KeF/5wocrn5aig6T2/2qkO9xfekkZD3uRGQqWREDA02AQlQd5pHjS6Qxa
	 8weC9g62uAjjb3uZIW5TBZU12v59YSxywhXUZO2jmVr387Vt0p2Ihpf80dmX2GRKEm
	 xNbuPuadOkENs4p2SRnZ24jZLBqFRob/kCKD3ipPA6z00fRWSugZc39NEtUn47c463
	 2NRDl4cqVkGGH8Gni8uTIxILYpMIw6HsxS7KoSsUTvog1fQbvqbOt+LokHzhfxLUEK
	 PHBbakhdrlnbpzca0nVWm9LB11N57cHUXHASO5iSXMf8JFtz30QRlSrH4VTyU2LAI6
	 S5a1wrQChBisQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 638F340B50;
	Sun, 13 Dec 2026 21:36:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4B0125E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:36:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C667F400E6
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:36:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZOXo1dA70Uw for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:36:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 26B21400CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 26B21400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:36:03 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 1C3F519F57E;
 Sun, 13 Dec 2026 22:36:01 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:36:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:36:01 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-44-james.hilliard1@gmail.com>
References: <20261210223840.3536640-44-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <332803c81bbbf6b7414b2dea8edeab59@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-zeroconf: bump to version
 0.154.1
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
