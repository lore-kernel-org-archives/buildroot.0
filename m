Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DE2606A6B8
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BLNUSj9R
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 783BC80841;
	Mon, 28 Dec 2026 15:46:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r1YmTO_Xwgm7; Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B2C02807D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472818;
	b=gW5FxPuOJx3bYMkTF/TPbsE4mAwwR8OYIn41MeZkb/sRTRlZl8pxt6VaTd5yjveLNnfY
	 1W6xSA9waiOzdYAi6eluWcW1wN5GozPwcyYKV7tovoJI2eSEHZU0ts2FhrnoA9VuNwtn+
	 U5cT7ukhNijvxtiU0bQpMvdsgGE2zZQdQFBuewQb/CG4/GeN4Tq6sKF1XIGUfptaA0fOe
	 HkSsft8qzCs52Mhlxz2hDR8g+kppp+W7shUEnZiIIrmvBhJXjG/kSCxSXUPRVZ27zO6QF
	 ADIMfjqWfUzuqKNCenE0AA+Jgz2an5QVjCHjW2i8y6N6eOXQgqD9C9LklBM5yZyWyWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1PeLH5hmNvbkMlc90rV9Fce4Efu3UxPY9BpUeGE7eqI=;
	b=LfMZyx5dbPJXobKZLUDuoBg94n8wxOKBvonbdMeZ3Cxm4/g5yuI+McJ81TouKvlfyn3/
	 H7gL6pXD4Wz93PSzMZVQkF3m4ieUYhuYmQlkPFe6Lj7VhmON4VpH9tvY1pS3Xo/Qct+AS
	 2a17q25VrW6i8GOEKgmAMm39RpdxbN8As5kmgKiV5kAGElB81P7lwBguUjHtKnF7Z1fHg
	 RBdBlLcXEXsuE3vmloBNH4RNUqiUq7a/RGfNAA9PbUIw01/LpZ/FqzSHyQyeTwbxVjeRO
	 ohqTwLFcQlrFmwmnGYGCe0JMd5ilZf2ntvwJOJB5oUswcdv9qfi1iiynAKFKIs/o3Dw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472818;
	bh=1PeLH5hmNvbkMlc90rV9Fce4Efu3UxPY9BpUeGE7eqI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BLNUSj9RQ7spN+ABiMQSArSayj3ehoa/oVCqHxJSvSds6VlwIrNaC/E3X1wUnW5Qn
	 SCXWaCTdf7RDl/e1bC5TTl5X1wZiJB35zvqaQjr4RZOxPtHf8t98kVZafpT+LsV+zd
	 LzdkDPgp1l7wxJS7jHRz8jzk6ZVdNZIHdbzFN6NeTZMylzUIbETBzGBVvpTn0sJDKR
	 4vOUFNt/1LagGVU0psUm3dcfHdjznQ3AF4D3al5N5w9iTC8vM27VhSejQ/2E2jhXuf
	 D0VZHi1z7h7eSWvF8nGsmAEtBji4XpeJDpX4sfiOnhDo/jQnHataXAJXj9M3zPHxxK
	 bDf5fV+8+isBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2C02807D8;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44EA63C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3715B605E4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FHUo6yHD8i9U for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:46:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 29DEE605C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29DEE605C7
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6ACD4C12D64
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A64FD60776;
 Mon, 28 Dec 2026 15:46:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CD0AF11550051; Mon, 28 Dec 2026 16:46:52 +0100 (CET)
Date: Mon, 28 Dec 2026 16:46:52 +0100
To: Baruch Siach <baruch@tkos.co.il>
Cc: buildroot@buildroot.org
Message-ID: <azKEZ4m99JVI-AAo@windsurf>
References: <dc481c244603afbe1043fa74a5efc82f3abc02c2.1798470635.git.baruch@tkos.co.il>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <dc481c244603afbe1043fa74a5efc82f3abc02c2.1798470635.git.baruch@tkos.co.il>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/openssh: update website link
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:10:35PM +0200, Baruch Siach via buildroot wrote:
> openssh.com redirects to openssh.org. Update the link accordingly.
> 
> Signed-off-by: Baruch Siach <baruch@tkos.co.il>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
