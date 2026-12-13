Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BA2606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q2eTmb8k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3DD2B40595;
	Sun, 13 Dec 2026 21:34:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5y2oHxZvOU7X; Sun, 13 Dec 2026 21:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7435C4053A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197645;
	b=fCt/zH1vEHb/3OHpUoHzC6SYTSihI8LajFzDFsoGHGll0YL0c/2R6OCwYstyq8ifhTux
	 LKTCuY8HIdIHUVl1JOUMvBogtO6REUe9zdrPwz+4fueWaXADEyQ3b1WHxk8Ze+fI2wzqe
	 hsl1qx+Y4Gm9QFD34nLtAAmgbso+f8tJQNZGZ4VVL6HRfQGyBLk+ApZQUi5tUKhtQIuJ9
	 fGl53jePH7Nvi0kF9nqz8vnzrFDOh4ppH+pmlAeXmL5BvgOsjpYluU77K03CwWrYarZZl
	 P2//VRjN4RijEjinnWRzrSoZaKD5vD7+7kiN0h9cjFmsEogYR/uMp1ZN3SvdM3z3Epw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=CilGaQaWN9ITI4pzQqR4kOu2sGqGMO6CpHp9hcFjLRKEYFwbmkG+wmKYh5UKf3nef0/a
	 x0wuqGTagzDrG3pAwsk+KQLKIHfzFgjdODUfDay7wCMupRRh8/EU9irZeRiKkBOFEWUOX
	 UFYgH+hwFkdRhMr/IRCJyhbC18eMZ+rlNjxzc5rj8aNwNxCLDgJeoz+R6ykFAIuQYG+ru
	 D0Q204sl3qtT1dVzWFwqLpawxLohPCOthvJgY/UiSmdY/GyopVg/yhoo/L/3zk6sDnxuz
	 h5AXCcTns0siMnXGRSlMc3CcZ2hDdPPHoQTHtcIq65T+NIR4Vhoh/zj6Kh9GKuygcTQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197645;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Q2eTmb8k1+lY48u7qriTwjbefmEa91ld94LiCxjgWD+2sONzEXRMsxRCsI9iMLKII
	 bSG9gkQde6eS0oc6KGdrAlYoMtAuyZT8bWTlTi/mY9sYWNjvLh69g8YW7aDbq6bWmD
	 EB7RXl0TE5zdBwCfWXTCy1i/gA4KefZpW5kEvO7abzi/wLSgggYSihA/2gbV2TLlIo
	 UwMD6ft1c7OlvYSTZKBw3y5lTm4pdKLJF/GV/8MuEPKj6fb04p0NhZVNhp2N7jaXR1
	 dsW8oobX6NKvMgEu9unpu9a7SkfDSl8Cd+inAFpPANx6h92fCtryNteAwkTQuKUReM
	 jOYeHBVja8/Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7435C4053A;
	Sun, 13 Dec 2026 21:34:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 99C85F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7F805400EF
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWIEce-FA9_w for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:34:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9255F400CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9255F400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:03 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id A585813F88E;
 Sun, 13 Dec 2026 22:34:00 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:34:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:34:00 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-38-james.hilliard1@gmail.com>
References: <20261210223840.3536640-38-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4f029e00741a4b19657fffdcec23a05a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-typeguard: bump to version
 4.7.0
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
