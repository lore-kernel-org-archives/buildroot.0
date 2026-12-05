Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EB1606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 16:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kWdReO7N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17CC26061C;
	Sat,  5 Dec 2026 16:15:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d9YauAzFUoPE; Sat,  5 Dec 2026 16:15:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6EE06063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796487304;
	b=MpkXekqRSC7Kcir8XtFZD0911WV6OmshNG9OtSiE4sMDkm5Z73ofMRDz1e8KTPAZ7CQ0
	 nkaOdhSQ+9TzNIdRbYL7izZ9HcVNR35XRE+LN0N84VUsh6x0SCBNUDpM6xxrLZ5ztOP0g
	 W7MJK+y1bHcq0ulZRAyDByw/FA6Y2ounOIw+6vI3rZewrWDsx5tTk5IpdCuYJnJXuc5vY
	 U9VuJBgZcMMZadtTCuOLl51nYL4l2dOyknLbWEz3PJfaGBfP0bsf+PzoGBGEsV8LCqEyg
	 NNJvnQG94UczNxbtmEuCTBeK5opuN1bsiv1VglFHnfYDxEdGm3QMpdva415lRzGJiAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796487304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=LjG4oIIK/fSDKc2RUk398a2TGleJkTzo702lqH+gt0k=;
	b=te3t4rwVFowDGytcB4vDWj3wBmEE5I0YGqvcqEuK7oECRrMnumESRvExvaBwyOULOy0F
	 8C6G21KeGhu9WlfhSV5GcjCifjsmX0/kGxZtYXjJ0hACFyBxqkwUxAW62uCUsuvfkKaHD
	 fWaB3Fu6t2N2GazZ73LlsE7Nqvf7OXmt7r77gp9oDPPkNYXUU8kc62M/xXa+lg0WZk2kk
	 5tyaKHwyPAeVUlC96qu8moX676Gi5U61FB96zcdIC3bSBRwVZ3/YlZjMUrIQe+24db0MQ
	 mUrudlMRa3Jsp8rzRUjgxqnmpXZma2a5hgPci9fGYCEDbxLjwAo4zjumQ3cGep2UoTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796487303;
	bh=LjG4oIIK/fSDKc2RUk398a2TGleJkTzo702lqH+gt0k=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kWdReO7NnqJf9TMMvNDyptNo+zPbj3Edf7l/jPmb3aIUeGtvsZIILOMsVvIz/z3Su
	 ctJAUDlGscDZJc2jmVTWUHehoM8k9kK9YcdwVEv0az6S5KvT24WCpMLZeBQ9SVuxjS
	 r9juElMQ1tAnAl+LxctRY5uakCj0gvm+xQVXYeD2v2axg9IkR/MfPtRPWo6RoUecy6
	 euP5QdmB69j1jvv5Q6Dvuw5FTTkWt+LRf/shDDUxOiKFiGr306/8kbFxMCQYdXUoA5
	 eb11eeRPDObPT3QVyYLKAJT0KyACxWqfg2KNhTFTmC4oPRyumMzFl/4fb6eJmjafaF
	 0xpcEI8xU6Rqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6EE06063E;
	Sat,  5 Dec 2026 16:15:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA4EBA35
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:15:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD1E2405C4
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-EP-5WOdH_I for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 16:15:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A00A040589
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A00A040589
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:15:00 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id EE69BB00579;
 Sat,  5 Dec 2026 17:14:50 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 17:14:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:14:50 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>, Roy
 Kollen Svendsen <roykollensvendsen@gmail.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Baxiche Su <baxiche@gmail.com>
In-Reply-To: <20261122202154.3606582-4-angelo.compagnucci@gmail.com>
References: <20261122202154.3606582-1-angelo.compagnucci@gmail.com>
 <20261122202154.3606582-4-angelo.compagnucci@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <6cedf9d8b6b78829244c443793897cee@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 3/4] support/testing: add qt6 runtime test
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

On 22/11/2026 21:21, Angelo Compagnucci wrote:
> Run a QML file with the qml tool of qt6declarative. It checks:
> 
> - the JavaScript engine of QtQml;
> - the creation of a Qt Quick object;
> - XML parsing with XmlListModel, done by QXmlStreamReader of qtbase;
> - a Canvas drawing from an SVG path string with Context2D.path;
> - an SVG image, loaded by the image plugin of qt6svg;
> - a WebSocket echo over the loopback interface (qt6websockets);
> - a distance between two coordinates (qt6positioning);
> - an SCXML state machine (qt6scxml);
> - keyframe interpolation (qt6quicktimeline).
> 
> The test uses the software renderer of Qt Quick and the offscreen
> platform, so it needs neither OpenGL nor a display. It runs on the
> armv5 kernel of the test infrastructure, so no kernel is built.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks. For info, I added a simple
"qml --version" invocation in the test. See:
https://gitlab.com/buildroot.org/buildroot/-/commit/71e73f1ef0108447ffad240a0e1430f6c9a34eb7

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
