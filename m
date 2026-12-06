Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7779606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a2y7Iulx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=e61a4ttJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9727C810B6;
	Sun,  6 Dec 2026 15:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HsFJOpSdCAnc; Sun,  6 Dec 2026 15:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C2F92810A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570261;
	b=JBufjWB5ZFERwVS0Cfh3AYk29LvkEfXBZiXS51XZ71xYWaCvjtyPNPWXE558Y0Ua8am9
	 00es4JssumfdRHd9dMXt7yN5OwNpiNT0See1tRcYCFfGwY58LS5mBtsgf1hVh68Nlu0Ej
	 DywITKsrvItwaM513Cj3QndJMig6wI4hejEyMTiOeRN/2UKdaUQykwPTe1Og8b+suddFy
	 AtENCQ4WELig4q79+5726yiHjeC0FAJQcPQYX2IbSs9dLBuz4OaiJ0MMIY/ZvMFulnDnk
	 3UOiXBmbUyq78yyhE1fcZyCd+liqisBrcz+FpvzE+H/1qrYGdtV6YikbGKo5eruEdoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Bvb2DYWLlMQPTZg5OSpZZD28hklUWYlMxQBbB4WTyxE=;
	b=MhghJFos8t0reBex7rW/DYjOgEf8uOeVBA/xNXXpylqu9yyZyyVo2miu2nytm4Nluf6G
	 D3bC6Ew+bJg+L4VOZKuqnEy8TXZwNQOB66cIrs7jeekecGEHO7Of/pjPVjiWjZNYalU/s
	 p1KF3T12EE183qLf0e+9T6puNc+WOWLT2c0wr9L/J414Gmn4VSD3fXwLHOYk6VBMTe8m4
	 qvwl8QMNGJBtXyzP5FMAWoe2sF7JpJOqdyt4rizj9nplSb4J0X3Twwy4WqKjGyZgWPj1Y
	 xjUTEU9VHi4TB3fb39AjO+ga8MYWMpC88tsrVflU6Aej4rX8fZ83itRjf9fe/UG/KUw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570261;
	bh=Bvb2DYWLlMQPTZg5OSpZZD28hklUWYlMxQBbB4WTyxE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=a2y7IulxQagQQsG48B9Hi+P6VWEYIKCDkFOLY6C1rGU/kmjV4t2sL/yFjxpy7pdzj
	 +zNHreAZmWGk04044Q3DjVGwSicrUoIL8BV7hqHneDHGwyHyC42KFTUKZhGFQPnI0U
	 kv2WMrACKJnQRsFwOXSm3CpxuXFqjKiub5rbeq78rAGqaZsrpyjKecxahf434gIESU
	 yRwYXtWRYrZB0dvUGb7K0tiqBPbG/7HtOQpQyXOL2hWcq3hnTOUMwxYZfxGBtWP9X0
	 FUivNvK4HuoBTd1wcLn81G7yhMGSuA9fEhvtOMHG7Zf35rV038f3UzUdg7FQVa8rri
	 vMpuz5HUE3tgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2F92810A0;
	Sun,  6 Dec 2026 15:17:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E56C32C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBE1F40699
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JYhBIHZZOabS for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD36340695
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=e61a4ttJ
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD36340695
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:38 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzbx2uSoW41baDzcx6dDf; Sun, 06 Dec 2026 16:17:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570256; bh=bUrUQ/KuvpIeyJbh7a8f3e+NZzJLbK5+QqN3wlOTwrk=;
 h=From:To:Subject:Date:MIME-Version;
 b=e61a4ttJJRKaedotlyGxukfovU8rjelAblppB70aCqt0UxOz9TPzxhpKhztkFJmvy
 42sIPl6RLw/FBn0QWhNwJjmbdUUt1oRC7q+wYy4IPXvnWIlCeXAzcAT6duUAjK/ihw
 4gHKagqsS6+DM3qkE3TVLLm2fPKl/449PCCmGqL97McbKRYdyxzdy5rWGx3+3QgMCw
 lF9L8C/ijyoHihJoS98An9GHP5oIdDujfUL4Ely4zs5CX3JeV3EXcwFmII5I1O2T20
 tLE9+HXM+qX0mkl9brenBKAboGZ7mdcKzcPAt/YZo5oMbiJJ3Xn1ARjsCzm+ZnmJJF
 DLBc7oWmIDV8A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:32 +0100
Message-ID: <20261206151735.3236407-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151735.3236407-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151735.3236407-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOFrChiGDyvKwZRVL9/sb8dpodWoSQ4UjWav9C9TYk/odMxl9kikpxuV8nJJ/bqKUMjMadb4Qir+aU22WJ3M4o1bdX8RGAXkGqolV99hE4dt7fTcCyQw
 3OK3QPi3Tm5wlrQDbKflgXiDgGDMc4FfZDrcQYKpU+7LYni2SB4RyafEoUUBab+sPTFSEMi+QWcsqPtGrSJRfL3i+0K2z8X4AjyEJgvdj/wtU3aT1myiUitx
 SqvX5GSNoC5DcWI4laZsESv8TlqICNGGqPn4hFACZw0N8ZduIx/pifSHYxbrYZrL4Th0G9T9XeIUC1CDGLFnaSlf9TcZlWzrVob7R3rI4vP+TDEbeuhiy3Dk
 Znw5CIooMYjB6bB+iQrXTbMN/15e6taeU1T/getY+5NQWYA82fJYWyvHCyV0ksfSXX9CkkZfexUOhIbYFYwpA/BfdoqIF4vKE93yZinl8x7UuYztJqxMG2xO
 iW5vyooxoli1ls470yqtJiixDJg89sNFhixYviw56kLnmiCnQExF5r0JOys0A5WxraXXVaOnuqjPc1KSbJk5nGL1Dlo/UzMLf9AkqDJLXnJEgc6ZyL/ldRbp
 4nt/E21RmUj/ilq9pw1Bi9kschDB5eJ8PzR1VilsNarNAVSwoB8oS93i453o3L1+guzJc3MRy2is+1K/jobxpDCBVpHgzLOhXghstUR28tPlH2RDrwXejkUi
 M92UasU1q0X3pb73HDS7MF6RvBbwPLcCJ8fEy09/pAIbas0+XDYiPpoBkbsHMEnHyAFlVNm9mF2aMrKTMqjNIQ6SpCrrBOJnkyuyCBIr/IDNpMWWy8nkmwPc
 E88Cgi0SQ7XQzLSlflSsjYQLlSDZLhgI253oYpQfI15IhAS8DdyFxEQVJsyS8uuAvXeObTGurZoVqOaAu/L0uBPmanQoePo6MoIbL7aT+5HHMqujRwRrAv+/
 TkrlKrqyMScI7j6LN+ZYQURHtDqUfcQrtcKOKBUTwxw+94kjTrQm8S8LbUpDpMVWMcDOoX+1HDdyXmiq6wTmpwpMADJTK4vDg8mccD9Mjgp2P2s/cTDCBPrA
 34XbQxFjtSHiahuFwqBT+LwRwRMycDo96uK5raEQx3amWMl1Rs1p9r4q1UlGQsY+UH0ZunkBqG1NmaY8A8vLz6ukLxPXeRXhuLj/TyWD1WD1yhjnCj3LrN9b
Subject: [Buildroot] [PATCH 37/45] board/qemu/x86_64-efi: use the uefi
 shortcut in genimage.cfg.in
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check-package doesn't check this file, since it contains placeholders, but
the same rules apply:

 - avoid single letter shortcut for partition-type-uuid

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/qemu/x86_64-efi/genimage.cfg.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/qemu/x86_64-efi/genimage.cfg.in b/board/qemu/x86_64-efi/genimage.cfg.in
index 7b2f497316..061af8cb2e 100644
--- a/board/qemu/x86_64-efi/genimage.cfg.in
+++ b/board/qemu/x86_64-efi/genimage.cfg.in
@@ -19,7 +19,7 @@ image disk.img {
 
 	partition boot {
 		image = "efi-part.vfat"
-		partition-type-uuid = U
+		partition-type-uuid = uefi
 		offset = 32K
 		bootable = true
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
