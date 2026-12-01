Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612D2606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nhVUgYIW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4529A81E6A;
	Tue,  1 Dec 2026 18:31:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 770GXC2vpzYG; Tue,  1 Dec 2026 18:31:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F4D381E62
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149914;
	b=pM5XT7CS/ZF4DrSqyDO56BfvzLRUnWsgGVUT/i0c7ZHGFgt2GHBlRvZAlOYiW0d8Odrt
	 nCsLw0DVnWsDpXO/3WAEkJyub0enDbav7tbk2ZpD4F5nwEY53QcF2n8nnPzl3vH5t/JhC
	 vXJRJPy66RJfJGlC36b4RFjbxDG9TJt/tD1nucbN3T1KVWQCu3AtTiuxrZgOi4M/Ibxyq
	 0ddk4OqYb2MjbBhNUDZN9HFJuUbEo5m/kAryS8ob7RAc7xxrkoqj8x/wKYsQWvE8W18W5
	 LoMotF5eQMpTN0y7EZ1J9WolZn7fbYmoGwU7lUUUIExe27CamSFLoRjtAlQfXXMj4ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=XQR8+3f/uDobNXHQI283dE6VATWm+ZnT8yIhEy7FZUY=;
	b=K4UmkuYvKFXvov5h76wggzi5OBPR8kZ+j8lDbviCxQ5w2XsBVE3ri8xZeReYNNZoWDoR
	 F3/tKXX3TP3QMwCEGT73K4no7FuvOnUCG8jBeF8SgizTQm7sc+B5AoTTPW+LvzWme4sPw
	 LV/u5qxIh6DOZ3IaFm6TiUQgeXiedY9gQgkbgOi9SehXgxcYyPSBLK5pa7AXMgX3lU4tt
	 jAapOmf1PBdDaKCCCqmGA9DDU3N7ERyTS8l85HoT3AENhQaW8rB9NDrskemB+fu1aS9Wj
	 U2j+lqJ/A+EJVl5gWjBJtmF38wKYC/YFbamoSmJkMR0D/hcrahRD4cQiEFaNMt6AUqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149914;
	bh=XQR8+3f/uDobNXHQI283dE6VATWm+ZnT8yIhEy7FZUY=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nhVUgYIW1wDl6t0I6gyV7WkkCTEt3WXe4Ro9FBN8ps5fdORsjyhMWv/u1KKYGVsQJ
	 fKXEbg+iJv3LZKEr9wiZqe6a4GudqNm4FmldNnVQxnaPELKe+E0l5cmWH/umNG28jA
	 o3qpUwpyjRJHQpklkGlmze9IuxI9bOrjD/e21RQ0xDabhAlilT/E8KgH9yg1ZM8Ttl
	 Jkl3yujyDZwomMrqcZGlQ/LeZYMBGTpkE3cGd+EKTC7NVFI8tMst7JgAIRyS/ZQ9B4
	 JWiI0pwmFDqkOOfo/lAvdir4GjFWqEnAOfVBMGlt8MVUNBeO6f3KTJfCePHc8HdzDP
	 kQmMHZ4cb42Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F4D381E62;
	Tue,  1 Dec 2026 18:31:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F3138529
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E40764038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sQqHySxg6m9t for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 23A874016B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 23A874016B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:31:50 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796149908; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:n+jBlIMSA5LjgTsXp2tJ+Lx6pTeT
 mwUi4g8MP276NfbjsZlsp5Tt2gVimKALRyWt1cj5XHzAFfSIADeIqJO0Gqa9yr8zMAAmgrrnbGq
 4trjBFOEVCUwqQVAzXzE0SLTBQprjTPjiuiQjc8G4KqXrhWirnIzGLvs2Rtabz2ULIBf6xFCgPX
 xJOEBTUDY2EG5sRwW/aPNnTAqzuGrLl6v7TNhgFThYmP7l3GXt6qWrke1GM8nSrKnT3O+jnJgU6
 YD219WXZA4EYs2tNeabK5bq5OB3QKeSLjdCiw5teMvBMtxEsDgTAaI76szUNsBsHegWjtHQksCv
 azebPFAqG9Cszg==;
Message-Instance: m=1; h=sha256: /MQWkffL4QSwnAgeMWJKrBI1q1rLd8hCdEan4fE1V3o=:
 cm7INnN5IwPwukf9nwoutM7pAmYxIYx7CBk3LV0bG0w=, sha512:
 YRyWisx6m74mEP8zeKzmJRFh3ipG5tQY0t6dOejNw4P3/LMbwiozBQ3p0WWWknv6bwMTp0LaushrjMq4YIEs1Q==:
 V8uoXiryxgnkU9vStQFufu8DtwBZ7KBeCgnHg/ARpYKFf7e94vgsIQc1eQYrPZhZJHd19jL4Rr2TiKz7MkuLUw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MdebB-1y7WPS1Rfl-00idFK; Tue, 01
 Dec 2026 19:31:47 +0100
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 19:31:35 +0100
Message-ID: <20261201183135.4135021-3-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201183135.4135021-1-fiona.klute@gmx.de>
References: <20261201183135.4135021-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:EYRAmHtWb7dwe1N8LjRaWuwPE49uxIejuUeVa6XcLLipk6n7wPa
 gKBNJwz8ny6A8ce/HkKT+GYMXZy/WEoJ4yhr6b9ume0uzP3MC+CL1XcKUf4GuEWFUFSufIN
 Eds2VcnKm+JdL4LpUeLs+AXP2XLy4WXnJAStmiEDIrQCyyDobmwdwcJaQHfZ1ek/MMnYonP
 1KnQ0pkdltncOi3thOAqw==
UI-OutboundReport: notjunk:1;M01:P0:/IfWPBgeqlY=;IrKyN+O3kiRds7KH+8SckfitEHv
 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
 rkHdJjM6GPH0=
Subject: [Buildroot] [PATCH next v5 3/3] package/lvm2: enable udev
 synchronization if libudev is available
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Udev synchronization avoids warnings such as

> dm-3: Failed to create/update device symlink '/dev/mapper/data', ignoring: File exists

and duplicate device nodes, in this example:

brw-rw----    1 root     disk      253,   3 Oct 30 20:38 /dev/dm-3
brw-------    1 root     root      253,   3 Oct 30 20:38 /dev/mapper/data

With udev synchronization enabled /dev/mapper/<volume> is created as a
symlink as expected (different dm-* numbering after reboot):

brw-rw----    1 root     disk      253,   2 Oct 30 20:46 /dev/dm-2
lrwxrwxrwx    1 root     root             7 Oct 30 20:45 /dev/mapper/data -> ../dm-2

When udev synchronization is enabled, libdevicemapper.so is linked
against libudev.so.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
Changes v2 -> v3:
* New patch. I had seen the warning before and been surprised at the
  duplicated device nodes, but didn't make the connection until
  reworking this series (and the systemd updates).

 package/lvm2/lvm2.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/lvm2/lvm2.mk b/package/lvm2/lvm2.mk
index 2656d81716..504cbaff0a 100644
--- a/package/lvm2/lvm2.mk
+++ b/package/lvm2/lvm2.mk
@@ -40,6 +40,7 @@ LVM2_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR)
 ifeq ($(BR2_PACKAGE_HAS_UDEV),y)
 LVM2_CONF_OPTS += --enable-udev_rules
 ifeq ($(BR2_PACKAGE_HAS_LIBUDEV),y)
+LVM2_CONF_OPTS += --enable-udev_sync
 LVM2_DEPENDENCIES += libudev
 endif
 endif
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
